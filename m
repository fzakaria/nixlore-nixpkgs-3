From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: busybox installs all applets as symlinks by default
Date: Sat, 31 Oct 2015 22:01:49 +0000
Message-ID: <10716.c152776501@nixpkgs.nixlore.dev>
In-Reply-To: <10716@nixpkgs.nixlore.dev>
References: <10716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10716#issuecomment-152776501
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IMO the purpose of `packageOverrides` is exactly when you want to override **every** usage of a certain attribute, as there's no other easy way AFAIK. Was that unclear from the documentation? (If so, maybe we should improve it.)

As I've shown, there is an easy way to override a package you put into `systemPackages`.
