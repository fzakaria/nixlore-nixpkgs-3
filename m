From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Unable to mount NTFS drive from Nautilus
Date: Fri, 29 Mar 2019 20:28:58 +0000
Message-ID: <58554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/58554
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When I try to open a NTFS-formatted drive from Nautilus, it fails with:

```
Error mounting /dev/sdc1 at /run/media/jtojnar/Elements: wrong fs type, bad option, bad superblock on /dev/sdc1, missing codepage or helper program, or other error
```

I see the following error in journal:

```
ntfs: (device sdc1): parse_options(): Unrecognized mount option windows_names.
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/58554
