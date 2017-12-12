From: "themoritz" <themoritz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python.pkgs.kafka-python: init at 1.3.5
Date: Tue, 12 Dec 2017 07:52:49 +0000
Message-ID: <32570.rc156290815@nixpkgs.nixlore.dev>
In-Reply-To: <32570.rc156160980@nixpkgs.nixlore.dev>
References: <32570@nixpkgs.nixlore.dev> <32570.rc156160980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32570#discussion_r156290815
X-GitHub-Login: themoritz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/kafka-python/default.nix b/pkgs/development/python-modules/kafka-python/default.nix
> @@ -0,0 +1,21 @@
> [...]
> +
> +  buildInputs = [ tox ];
> +
> +  meta = with stdenv.lib; {
> +    description = "Pure Python client for Apache Kafka";
> +    homepage = https://github.com/dpkp/kafka-python;
> +    license = licenses.asl20;
> +    maintainers = with maintainers; [ ];

Sure, I can fix it when it breaks.
