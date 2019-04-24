From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wireguard: add generatePrivateKeyFile option + test
Date: Wed, 24 Apr 2019 10:30:34 +0000
Message-ID: <60138.rc278059042@nixpkgs.nixlore.dev>
In-Reply-To: <60138.patch.f57fc6c881ff@nixpkgs.nixlore.dev>
References: <60138@nixpkgs.nixlore.dev> <60138.patch.f57fc6c881ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60138#discussion_r278059042
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/wireguard/generated.nix b/nixos/tests/wireguard/generated.nix
> @@ -0,0 +1,57 @@
> +import ../make-test.nix ({ pkgs, ...} : {
> +  name = "wireguard-generated";
> +  meta = with pkgs.stdenv.lib.maintainers; {
> +    maintainers = [ ma27 ];

Would you mind adding yourself as maintainer here as well? :sweat_smile:
