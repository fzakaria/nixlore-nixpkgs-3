From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] liblo: 0.35 -> 0.36
Date: Wed, 09 Dec 2026 17:03:44 +0000
Message-ID: <599679.rc4860442347@nixpkgs.nixlore.dev>
In-Reply-To: <599679.rc4859815348@nixpkgs.nixlore.dev>
References: <599679@nixpkgs.nixlore.dev> <599679.rc4859815348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599679#discussion_r4860442347
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261209170344.0NCa2bqgSIe4Ae3_2WMJOeKx8n25XEOeKJ6xBQGPDFg@z>

> diff --git a/pkgs/by-name/li/liblo/package.nix b/pkgs/by-name/li/liblo/package.nix
> @@ -1,31 +1,40 @@
> [...]
>    meta = {
> -    changelog = "https://liblo.sourceforge.net/NEWS.html";
> -    description = "Lightweight library to handle the sending and receiving of messages according to the Open Sound Control (OSC) protocol";
> -    homepage = "https://sourceforge.net/projects/liblo";
> -    license = lib.licenses.gpl2;
> -    maintainers = [ ];
> -    platforms = with lib.platforms; linux ++ darwin;
> +    description = "Lightweight library for Open Sound Control (OSC)";

it is a rephrase of the readme headline, to make it more clean and clear

> liblo is a lightweight library that provides an easy to use implementation of the OSC protocol.
