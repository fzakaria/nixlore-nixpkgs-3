From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Change download URL for IDEA editor
Date: Sat, 07 Feb 2015 11:28:40 +0000
Message-ID: <6211.c73360564@nixpkgs.nixlore.dev>
In-Reply-To: <6211@nixpkgs.nixlore.dev>
References: <6211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6211#issuecomment-73360564
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@boronine, two formats are accepted: base16 and base32.

```
$ nix-hash --type sha256 --to-base32 167384bfb2a1a53658cf7e069f666ff05c6a737c4bcc4145a4034ea8dabf8c07
01wcpzdahkh3li2l3k2bgirnlp7hdxk9y1kyrxc3d9d1nazq8wqn
```
