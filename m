From: "chris-martin" <chris-martin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: How do you generate libreoffice sources?
Date: Fri, 16 Sep 2016 02:01:46 +0000
Message-ID: <18649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18649
X-GitHub-Login: chris-martin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't figure out how to run [`generate-libreoffice-srcs.sh`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/office/libreoffice/generate-libreoffice-srcs.sh).

There's a comment at the top that seems to be a hint, but I don't know what it means:

```
# Take the list of files from the main package, ooo.lst.in

# This script wants an argument: download list file
```

This is some very... advanced... bash for me, and I'm not making much progress trying to read the code. Should we consider rewriting this is something that might be easier to read?

cc @7c6f434c

---
GitHub: https://github.com/NixOS/nixpkgs/issues/18649
