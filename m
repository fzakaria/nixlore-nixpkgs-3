From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bslizr: init at 1.2.0
Date: Wed, 30 Oct 2019 10:36:01 +0000
Message-ID: <72256.rc340538631@nixpkgs.nixlore.dev>
In-Reply-To: <72256.rc340456720@nixpkgs.nixlore.dev>
References: <72256@nixpkgs.nixlore.dev> <72256.rc340456720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72256#discussion_r340538631
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/bslizr/default.nix b/pkgs/applications/audio/bslizr/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +
> +  installFlags = [ "PREFIX=$(out)" ];
> +
> +  meta = with stdenv.lib; {
> +    homepage = https://github.com/sjaehn/BSlizr;
> +    description = "Sequenced audio slicing effect LV2 plugin (step sequencer effect)";
> +    maintainers = [ maintainers.magnetophon ];
> +    license = licenses.gpl3;

Thanks, done!
