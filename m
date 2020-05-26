From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lkvm: init from https://git.kernel.org/pub/scm/linux/kernel/git/will/kvmtool.git
Date: Tue, 26 May 2020 18:34:39 +0000
Message-ID: <72699.rc430624068@nixpkgs.nixlore.dev>
In-Reply-To: <72699.r418570343@nixpkgs.nixlore.dev>
References: <72699@nixpkgs.nixlore.dev> <72699.r418570343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72699#discussion_r430624068
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/lkvm/default.nix b/pkgs/os-specific/linux/lkvm/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    homepage = https://git.kernel.org/pub/scm/linux/kernel/git/will/kvmtool.git;
> +    description = "Native Linux KVM tool";
> +    longDescription = ''
> +      kvmtool is a lightweight tool for hosting KVM guests. As a pure virtualization
> +tool it only supports guests using the same architecture, though it supports

why is this not indented?
