From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] WIP: splitting packages into multiple outputs
Date: Fri, 27 Nov 2015 07:34:36 +0000
Message-ID: <7701.c160059202@nixpkgs.nixlore.dev>
In-Reply-To: <7701@nixpkgs.nixlore.dev>
References: <7701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7701#issuecomment-160059202
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra, @rbvermaa: we're getting loads of failures on Hydra due to low disk space, especially [this particular jobset](http://hydra.nixos.org/jobset/nixos/closure-size) is killed. EDIT: I tried to ping you about same failures on different jobsets yesterday on IRC, but without success (I do understand that you're constantly overloaded).
