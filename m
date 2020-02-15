From: "notpeelz" <notpeelz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: steam missing dependency: lsof
Date: Sat, 15 Feb 2020 16:41:25 +0000
Message-ID: <80184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80184
X-GitHub-Login: notpeelz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Steam shows "Show in Steam" instead of the appropriate options without `lsof` installed:
![image](https://user-images.githubusercontent.com/920910/74591617-66dcaf80-4fe7-11ea-9986-599e579cf35c.png)

The following gets printed to stdout when right-clicking on a friend:
```
sh: lsof: command not found
```

With `lsof` installed:
![image](https://user-images.githubusercontent.com/920910/74591670-d6529f00-4fe7-11ea-9de9-3850718409c2.png)

NixOS version: 19.09

---
GitHub: https://github.com/NixOS/nixpkgs/issues/80184
