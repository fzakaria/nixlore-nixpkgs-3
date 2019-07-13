From: "alexarice" <alexarice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fly: init at 5.3.0
Date: Sat, 13 Jul 2019 18:33:46 +0000
Message-ID: <64714.rc303214598@nixpkgs.nixlore.dev>
In-Reply-To: <64714.patch.9e465d2f60ea@nixpkgs.nixlore.dev>
References: <64714@nixpkgs.nixlore.dev> <64714.patch.9e465d2f60ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64714#discussion_r303214598
X-GitHub-Login: alexarice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/continuous-integration/fly/default.nix b/pkgs/development/tools/continuous-integration/fly/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    description = "A command line interface to Concourse CI";
> +    homepage = https://concourse-ci.org;
> +    license = "Apache-2.0";
> +    maintainers = with maintainers; [ ivanbrennan ];
> +    platforms = platforms.linux ++ platforms.darwin;

List concatenating these two seems like an odd thing to do
