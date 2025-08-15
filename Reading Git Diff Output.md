# Reading Git Diff Output

## 问

diff --git a/mod.txt b/mod.txt

index a40d9b7..6c8c5b2 100644

--- a/mod.txt

+++ b/mod.txt

@@ -1,2 +1,4 @@

 mod、mod、mod、mod、mod、mod、mod、mod、mod、mod、mod、mod、mod、mod、mod、mod、mod、mod、mod。

 add mod.txt

+

+modify

diff --git a/new.txt b/new.txt

new file mode 100644

index 0000000..580102c

--- /dev/null

+++ b/new.txt

@@ -0,0 +1,2 @@

+new、new、new、new、new、new、new、new、new、new、new、new、new、new、new、new、new、new、new、new。

+add new.txt

diff --git a/old_name.txt b/new_name.txt

similarity index 77%

rename from old_name.txt

rename to new_name.txt

index d55c5f4..f5e3eee 100644

--- a/old_name.txt

+++ b/new_name.txt

@@ -1,2 +1,2 @@

 old_name、old_name、old_name、old_name、old_name、old_name、old_name、old_name、old_name、old_name、old_name。

-add old_name.txt

+rename old_name.txt to new_name.txt

以上是git diff 的信息，如何阅读？


## 答

`git diff` 是一个非常有用的命令，它会展示文件在不同版本之间的差异。你提供的输出展示了三种不同类型的变更，让我们逐一详细解读。

### 第一部分：修改的文件 (`mod.txt`)

这一部分展示了一个被修改过的文件。

```
diff --git a/mod.txt b/mod.txt
index a40d9b7..6c8c5b2 100644
--- a/mod.txt
+++ b/mod.txt
@@ -1,2 +1,4 @@
 mod、mod、mod、mod、mod、mod、mod、mod、mod、mod、mod、mod、mod、mod、mod、mod、mod、mod、mod。
 add mod.txt
+
+modify
```

  * `diff --git a/mod.txt b/mod.txt`: 这是 `diff` 的头部信息。它告诉我们 Git 正在比较 `mod.txt` 文件的两个版本。`a/` 前缀代表**旧**版本，`b/` 前缀代表**新**版本。
  * `index a40d9b7..6c8c5b2 100644`: 这行包含了元数据。那串长长的数字是 Git 内部用来标识文件内容的哈希值。`100644` 表示这是一个普通文件。
  * `--- a/mod.txt` 和 `+++ b/mod.txt`: 这两行再次明确了哪个是旧文件 (`---`)，哪个是新文件 (`+++`)。
  * `@@ -1,2 +1,4 @@`: 这是**变更块（hunk）的头部**。它描述了改动发生的位置。
      * `-1,2`: 在旧文件中，改动从第 **1** 行开始，共 **2** 行。
      * `+1,4`: 在新文件中，改动从第 **1** 行开始，共 **4** 行。
  * 接下来的内容是具体的变更：
      * 以 `-` 开头的行表示被**删除**的行。
      * 以 `+` 开头的行表示被**添加**的行。
      * 以空格开头的行是**上下文**行，它们没有改变，只是为了提供参考。
      * 在这里，我们可以看到添加了两行新内容，一行是空行，一行是 `modify`。

-----

### 第二部分：新增的文件 (`new.txt`)

这一部分展示了一个新添加到版本库中的文件。

```
diff --git a/new.txt b/new.txt
new file mode 100644
index 0000000..580102c
--- /dev/null
+++ b/new.txt
@@ -0,0 +1,2 @@
+new、new、new、new、new、new、new、new、new、new、new、new、new、new、new、new、new、new、new、new。
+add new.txt
```

  * `new file mode 100644`: 这明确地告诉我们，一个新文件被创建了。
  * `index 0000000..580102c`: 这里的索引信息显示，旧版本的文件哈希是全零 (`0000000`)，这在 Git 中代表文件不存在。新版本有一个新的哈希值 (`580102c`)。
  * `--- /dev/null`: 旧文件是 `/dev/null`，这是一个 Unix 系统的空设备，确认了该文件之前不存在。
  * `+++ b/new.txt`: 新文件是 `new.txt`。
  * `@@ -0,0 +1,2 @@`: 变更块头部显示：
      * `-0,0`: 旧文件从第 **0** 行开始，有 **0** 行。
      * `+1,2`: 新文件从第 **1** 行开始，有 **2** 行。
  * 以 `+` 开头的行显示了新文件的具体内容。

-----

### 第三部分：重命名的文件 (`old_name.txt` -\> `new_name.txt`)

这一部分展示了一个被重命名的文件。

```
diff --git a/old_name.txt b/new_name.txt
similarity index 77%
rename from old_name.txt
rename to new_name.txt
index d55c5f4..f5e3eee 100644
--- a/old_name.txt
+++ b/new_name.txt
@@ -1,2 +1,2 @@
 old_name、old_name、old_name、old_name、old_name、old_name、old_name、old_name、old_name、old_name、old_name。
-add old_name.txt
+rename old_name.txt to new_name.txt
```

  * `diff --git a/old_name.txt b/new_name.txt`: 头部信息有所不同，它显示正在比较 `old_name.txt` (`a/`) 和 `new_name.txt` (`b/`)。
  * `similarity index 77%`: Git 非常智能，可以检测到文件是被重命名，而不是被删除后又新建。这个百分比表示新旧文件内容的相似度。
  * `rename from old_name.txt` 和 `rename to new_name.txt`: 这两行明确地指出了文件的重命名操作。
  * `index d55c5f4..f5e3eee`: 这显示了重命名前后文件内容的哈希值。
  * 接下来的 `-` 和 `+` 行显示了在重命名的同时，文件内容也发生了微小的改动：旧的 `add old_name.txt` 行被删除 (`-`)，并被新的 `rename old_name.txt to new_name.txt` 行取代 (`+`)。

总而言之，阅读 `git diff` 输出的关键在于关注**头部信息**来了解变更的类型（修改、新增或重命名），然后通过 `+` 和 `-` 符号来查看被添加或删除的具体代码行。
