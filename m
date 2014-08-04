From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Possible x-updates regression
Date: Mon, 04 Aug 2014 08:41:13 +0000
Message-ID: <3453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3453
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was packaging gdm lately, and it worked really fine before x-updates @vcunat . After x-updates I get the following: http://oi58.tinypic.com/160c701.jpg

In the journal:

```
FontConfig warning: line 26: empty font directory name ignored
Window manager warning: Log level 16: failed to choose a font, expect ugly output.
```

At nixpkgs 8f3d2b7

---
GitHub: https://github.com/NixOS/nixpkgs/issues/3453
