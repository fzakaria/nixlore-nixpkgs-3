From: "satshabad-cr" <satshabad-cr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't build numpy cross package for armv7 due to failure compiling gfortran needed in lapack and blas dependencies
Date: Thu, 21 May 2020 15:28:41 +0000
Message-ID: <88449.c632150862@nixpkgs.nixlore.dev>
In-Reply-To: <88449@nixpkgs.nixlore.dev>
References: <88449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/88449#issuecomment-632150862
X-GitHub-Login: satshabad-cr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for responding!

I launched this build on NixOs using an AMI on EC2 and I get the same result as in the issue report, here are the system details:

```
 - system: `"aarch64-linux"`
 - host os: `Linux 5.4.41, NixOS, 20.03.1926.f45ccd9d20b (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.4`
 - channels(root): `"nixos-20.03.1926.f45ccd9d20b"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
