From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] certigo: init at 1.11.0
Date: Tue, 21 May 2019 13:46:10 +0000
Message-ID: <61782.rc286032957@nixpkgs.nixlore.dev>
In-Reply-To: <61782.patch.530b1e729177@nixpkgs.nixlore.dev>
References: <61782@nixpkgs.nixlore.dev> <61782.patch.530b1e729177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61782#discussion_r286032957
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/certigo/default.nix b/pkgs/tools/admin/certigo/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +    sha256 = "1vi4gn484kc7vyxnm2nislzy587h2h4gc8d197vslhyfygac9y7b";
> +  };
> +
> +  modSha256 = "0x0iq3w5310dg8lp2kkw82iryfhs9p4707538f5dcxjsllpqvcvj";
> +
> +  meta = with stdenv.lib; {
> +    description = "A utility to examine and validate certificates in a variety of formats";
> +    homepage = "https://github.com/square/certigo";

```suggestion
    homepage = https://github.com/square/certigo;
```
