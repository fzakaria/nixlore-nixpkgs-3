From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] thunderbird-bin: adopt common update script
Date: Sun, 11 Dec 2016 16:02:30 +0000
Message-ID: <21062.rc91858728@nixpkgs.nixlore.dev>
In-Reply-To: <21062.patch.69c1b82d74cd@nixpkgs.nixlore.dev>
References: <21062@nixpkgs.nixlore.dev> <21062.patch.69c1b82d74cd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21062#discussion_r91858728
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mailreaders/thunderbird-bin/default.nix b/pkgs/applications/networking/mailreaders/thunderbird-bin/default.nix
> @@ -141,6 +146,72 @@ stdenv.mkDerivation {
> [...]
> +          done
> +        done
> +        cat >> $tmpfile <<EOF
> +          ];
> +        }
> +        EOF
> +
> +        cat $tmpfile > sources.nix

cp?
