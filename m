From: "kierdavis" <kierdavis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ckb: init at 0.2.6
Date: Thu, 12 Jan 2017 18:14:03 +0000
Message-ID: <21836.rc95850909@nixpkgs.nixlore.dev>
In-Reply-To: <21836.rc95842318@nixpkgs.nixlore.dev>
References: <21836@nixpkgs.nixlore.dev> <21836.rc95842318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21836#discussion_r95850909
X-GitHub-Login: kierdavis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/ckb/default.nix b/pkgs/tools/misc/ckb/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "ccMSC";
> +    repo = "ckb";
> +    rev = "v${version}";
> +    sha256 = "04h50qdzsbi77mj62jghr52i35vxvmhnvsb7pdfdq95ryry8bnwm";
> +  };
> +
> +  buildInputs = [

Thanks for the heads up. For future reference, what's the difference between `buildInputs` and `nativeBuildInputs`?
