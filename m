From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: grsecurity: Out-of-box experience
Date: Sat, 18 Jun 2016 21:22:03 +0000
Message-ID: <15293.c226965598@nixpkgs.nixlore.dev>
In-Reply-To: <15293@nixpkgs.nixlore.dev>
References: <15293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15293#issuecomment-226965598
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To do what the module does manually, you'd need to do

```
sysctl kernel.grsecurity.chroot_caps=0
sysctl kernel.grsecurity.chroot_deny_mount=0
```

and so on.
