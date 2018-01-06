From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Simplescreenrecorder: 0.3.8 -> 0.3.9
Date: Sat, 06 Jan 2018 02:36:24 +0000
Message-ID: <33497.rc160015197@nixpkgs.nixlore.dev>
In-Reply-To: <33497.patch.96507b7b569b@nixpkgs.nixlore.dev>
References: <33497@nixpkgs.nixlore.dev> <33497.patch.96507b7b569b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33497#discussion_r160015197
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/simplescreenrecorder/default.nix b/pkgs/applications/video/simplescreenrecorder/default.nix
> @@ -24,8 +24,8 @@ stdenv.mkDerivation rec {
>      done

The `sed` call is no longer necessary https://github.com/MaartenBaert/ssr/commit/853863a04c58539cc6d2a4ee680753d8618aa5a6
