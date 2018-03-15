From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xenPackages: deprecate Xen 4.5, security support ended
Date: Thu, 15 Mar 2018 00:42:43 +0000
Message-ID: <36770.c373222300@nixpkgs.nixlore.dev>
In-Reply-To: <36770@nixpkgs.nixlore.dev>
References: <36770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36770#issuecomment-373222300
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Btw,
@xeji thanks for reminding me about this
@7c6f434c thanks for reviewing this

Should I make a PR to move default `xen` from `vanilla` to `small` (that was the original plan, because this way we are going to be less out of date on qemu vulns) or are there any counterarguments to this? That would probably break some configs.
/cc @grahamc on this
