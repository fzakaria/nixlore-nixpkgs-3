From: "nckx" <nckx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `libvirt-1.3.0` fails to build on (at least) Darwin
Date: Mon, 04 Jan 2016 17:59:59 +0000
Message-ID: <12139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12139
X-GitHub-Login: nckx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@copumpkin & I both agree this [shouldn't hold up the update](https://github.com/NixOS/nixpkgs/pull/12051#issuecomment-168693420), but it would be nice if someone with the time, Darwin access & knowledge could have a closer look. I lack all three.
- It's most likely this bug: https://bugzilla.redhat.com/show_bug.cgi?id=1293060, but
- [that patch](https://bugzilla.redhat.com/attachment.cgi?id=1107788) doesn't work: http://lpaste.net/148430
- possibly due to the missing `rpcgen`.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/12139
