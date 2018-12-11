From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Go cleanup: use buildGoPackage whenever possible
Date: Tue, 11 Dec 2018 18:32:42 +0000
Message-ID: <51876.rc240737594@nixpkgs.nixlore.dev>
In-Reply-To: <51876.patch.8b3cacfdcf12@nixpkgs.nixlore.dev>
References: <51876@nixpkgs.nixlore.dev> <51876.patch.8b3cacfdcf12@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51876#discussion_r240737594
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/logstash-forwarder/default.nix b/pkgs/tools/misc/logstash-forwarder/default.nix
> @@ -1,26 +0,0 @@
> -{ stdenv, fetchFromGitHub, go }:

cc @rbvermaa @domenkozar regarding removal.
