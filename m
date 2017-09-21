From: "puffnfresh" <puffnfresh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] linuxkit-builder
Date: Thu, 21 Sep 2017 07:59:40 +0000
Message-ID: <29628.rc140172546@nixpkgs.nixlore.dev>
In-Reply-To: <29628.rc140168214@nixpkgs.nixlore.dev>
References: <29628@nixpkgs.nixlore.dev> <29628.rc140168214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29628#discussion_r140172546
X-GitHub-Login: puffnfresh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/hyperkit/dtrace.h b/pkgs/applications/virtualization/hyperkit/dtrace.h
> @@ -0,0 +1,209 @@
> +/*

Urgh yeah I forgot about this. This is from the output of https://github.com/moby/hyperkit/blob/master/Makefile#L154 - we don't have dtrace packaged so I can't really include it as a build step. The problem is that this might be platform specific, though it seems to work across the platforms I've tried.
