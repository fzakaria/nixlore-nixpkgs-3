From: "therealpxc" <therealpxc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fish: always set up the basic Nix env during shell initialization
Date: Tue, 07 Nov 2017 23:49:54 +0000
Message-ID: <30284.rc149539800@nixpkgs.nixlore.dev>
In-Reply-To: <30284.rc149317505@nixpkgs.nixlore.dev>
References: <30284@nixpkgs.nixlore.dev> <30284.rc149317505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30284#discussion_r149539800
X-GitHub-Login: therealpxc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/shells-environment.nix b/nixos/modules/config/shells-environment.nix
> @@ -172,6 +172,13 @@ in
>           export PATH="$HOME/bin:$PATH"
>         '';

No good reason. I'll go ahead and move it.
