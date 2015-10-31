From: "steveej" <steveej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: busybox installs all applets as symlinks by default
Date: Sat, 31 Oct 2015 20:12:49 +0000
Message-ID: <10716.c152767647@nixpkgs.nixlore.dev>
In-Reply-To: <10716@nixpkgs.nixlore.dev>
References: <10716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10716#issuecomment-152767647
X-GitHub-Login: steveej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat thanks, that works! Do you really think the default behavior is a good default? I'd find it better to set an override for the needed config in the initrd expression(s). It's not fun to try out busybox and suddenly have a broken environment.
