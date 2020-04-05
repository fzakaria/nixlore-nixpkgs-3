From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mongodb: 4.0.12 -> 4.2.5
Date: Sun, 05 Apr 2020 10:12:32 +0000
Message-ID: <84320.rc403679559@nixpkgs.nixlore.dev>
In-Reply-To: <84320.patch.d4898f47a799@nixpkgs.nixlore.dev>
References: <84320@nixpkgs.nixlore.dev> <84320.patch.d4898f47a799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84320#discussion_r403679559
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/scons3/setup-hook.sh b/pkgs/development/tools/build-managers/scons3/setup-hook.sh
> @@ -0,0 +1,84 @@
> +sconsBuildPhase() {

is this a copy of the existing setup hook?
