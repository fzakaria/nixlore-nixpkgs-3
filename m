From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] linuxkit-builder
Date: Tue, 26 Sep 2017 20:15:52 +0000
Message-ID: <29628.rc141170883@nixpkgs.nixlore.dev>
In-Reply-To: <29628.rc140168214@nixpkgs.nixlore.dev>
References: <29628@nixpkgs.nixlore.dev> <29628.rc140168214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29628#discussion_r141170883
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/hyperkit/dtrace.h b/pkgs/applications/virtualization/hyperkit/dtrace.h
> @@ -0,0 +1,209 @@
> +/*

I'd start by including this with a comment about where it came from for now. I do think we can package it (we sort of have a skeleton package for it) but it's a bigger story and not a crucial dependency.
