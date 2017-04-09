From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] notmuch: fix homepage and notmuch-mutt license
Date: Sun, 09 Apr 2017 18:41:49 +0000
Message-ID: <24777.rc110549886@nixpkgs.nixlore.dev>
In-Reply-To: <24777.patch.8be60fcb1d18@nixpkgs.nixlore.dev>
References: <24777@nixpkgs.nixlore.dev> <24777.patch.8be60fcb1d18@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24777#discussion_r110549886
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mailreaders/notmuch/default.nix b/pkgs/applications/networking/mailreaders/notmuch/default.nix
> @@ -99,6 +99,7 @@ stdenv.mkDerivation rec {
>  
>    meta = {
>      description = "Mail indexer";
> +    homepage    = http://notmuchmmail.org/;

The http variant fails to resolve for me; https works, however.
