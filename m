From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ckb: init at 0.2.6
Date: Fri, 13 Jan 2017 09:58:15 +0000
Message-ID: <21836.rc95966328@nixpkgs.nixlore.dev>
In-Reply-To: <21836.rc95842318@nixpkgs.nixlore.dev>
References: <21836@nixpkgs.nixlore.dev> <21836.rc95842318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21836#discussion_r95966328
X-GitHub-Login: Mic92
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

@kierdavis I can only quote this one https://github.com/NixOS/nixpkgs/issues/19370
