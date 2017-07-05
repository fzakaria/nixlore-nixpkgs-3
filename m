From: "vdemeester" <vdemeester@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [wip] docker: 17.03.2-ce -> 17.06.0-ce
Date: Wed, 05 Jul 2017 12:47:10 +0000
Message-ID: <27137.rc125632559@nixpkgs.nixlore.dev>
In-Reply-To: <27137.rc125629619@nixpkgs.nixlore.dev>
References: <27137@nixpkgs.nixlore.dev> <27137.rc125629619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27137#discussion_r125632559
X-GitHub-Login: vdemeester
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/docker/default.nix b/pkgs/applications/virtualization/docker/default.nix
> @@ -140,31 +157,19 @@ rec {
> [...]
> -    rev = "90d35abf7b3535c1c319c872900fbd76374e521c"; # git commit
> -    sha256 = "1m4fcawjj14qws57813wjxjwgnrfxgxnnzlj61csklp0s9dhg7df";
> -    runcRev = "9c2d8d184e5da67c95d601382adf14862e4f2228";
> -    runcSha256 = "131jv8f77pbdlx88ar0zjwdsp0a5v8kydaw0w0cl3i0j3622ydjl";
> -    containerdRev = "9048e5e50717ea4497b757314bad98ea3763c145";
> -    containerdSha256 = "1r9xhvzzh7md08nqb0rbp5d1rdr7jylb3da954d0267i0kh2iksa";
> +  docker_17_06 = dockerGen rec {
> +    version = "17.06.0-ce-rc2";

@NeQuissimus oh right, didn't update that yet.. was trying to figure out the errors before 😛
