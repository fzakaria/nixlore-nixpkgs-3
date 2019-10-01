From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protolock: init at 0.14.1
Date: Tue, 01 Oct 2019 15:43:57 +0000
Message-ID: <70167.rc330132295@nixpkgs.nixlore.dev>
In-Reply-To: <70167.patch.3e8b2966159b@nixpkgs.nixlore.dev>
References: <70167@nixpkgs.nixlore.dev> <70167.patch.3e8b2966159b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70167#discussion_r330132295
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/protolock/default.nix b/pkgs/development/libraries/protolock/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +    sha256 = "0assk7hp9s3m7zm5i1v0pggz00a54yf2w3y0b8mlq5v51y2h8h2z";
> +  };
> +
> +  modSha256 = "079hbv0f8k5lljrb1cr9568wq8sb9yry9smgbrji19yavd9fzcmh";
> +
> +  meta = with lib; {
> +    description = "Protocol Buffer companion tool. Track your .proto files and prevent changes to messages and services which impact API compatibility. https://protolock.dev";
> +    homepage = https://github.com/nilslice/protolock;

Please wrap the URL in quotes.
