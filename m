From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] notmuch: fix homepage and notmuch-mutt license
Date: Sun, 09 Apr 2017 19:01:58 +0000
Message-ID: <24777.rc110550347@nixpkgs.nixlore.dev>
In-Reply-To: <24777.patch.83fa2dc36998@nixpkgs.nixlore.dev>
References: <24777@nixpkgs.nixlore.dev> <24777.patch.83fa2dc36998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24777#discussion_r110550347
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mailreaders/notmuch/mutt.nix b/pkgs/applications/networking/mailreaders/notmuch/mutt.nix
> @@ -38,8 +38,8 @@ stdenv.mkDerivation rec {
>    meta = with lib; {
>      inherit version;
>      description = "Mutt support for notmuch";
> -    homepage    = http://notmuchmua.org/;
> -    license     = with licenses; mit;
> +    homepage    = https://notmuchmail.org/;

Can you keep the field alignment as it was? Other than that, I think this is good to go.
