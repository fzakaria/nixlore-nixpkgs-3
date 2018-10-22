From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libgnurl: 7.54.1 -> 7.61.1.
Date: Mon, 22 Oct 2018 15:22:08 +0000
Message-ID: <48792.rc227021547@nixpkgs.nixlore.dev>
In-Reply-To: <48792.patch.bf9412fe9700@nixpkgs.nixlore.dev>
References: <48792@nixpkgs.nixlore.dev> <48792.patch.bf9412fe9700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48792#discussion_r227021547
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libgnurl/default.nix b/pkgs/development/libraries/libgnurl/default.nix
> @@ -1,38 +1,30 @@
> [...]
>    configureFlags = [
> -    "--enable-ipv6" "--with-gnutls" "--without-libmetalink" "--without-winidn"
> -    "--without-librtmp" "--without-nghttp2" "--without-nss" "--without-cyassl"
> -    "--without-polarssl" "--without-ssl" "--without-winssl"
> -    "--without-darwinssl" "--disable-sspi" "--disable-ntlm-wb" "--disable-ldap"
> -    "--disable-rtsp" "--disable-dict" "--disable-telnet" "--disable-tftp"
> -    "--disable-pop3" "--disable-imap" "--disable-smtp" "--disable-gopher"
> -    "--disable-file" "--disable-ftp" "--disable-smb"

Removing these is fine, they're the default settings anyway.
