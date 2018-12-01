From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: copy systemd-binfmt.service in
Date: Sat, 01 Dec 2018 02:33:22 +0000
Message-ID: <11860.c443392337@nixpkgs.nixlore.dev>
In-Reply-To: <11860@nixpkgs.nixlore.dev>
References: <11860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11860#issuecomment-443392337
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to still pop up as an issue.
systemd reports:
```
proc-sys-fs-binfmt_misc.automount   not-found inactive dead      proc-sys-fs-binfmt_misc.automount
```
See also https://github.com/NixOS/nixops/issues/574 for a mitigation, but this could use a proper solution.
