From: "Taneb" <Taneb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] metamath: 0.172 -> 0.178
Date: Tue, 15 Oct 2019 12:37:36 +0000
Message-ID: <71177.rc334923799@nixpkgs.nixlore.dev>
In-Reply-To: <71177.rc334922713@nixpkgs.nixlore.dev>
References: <71177@nixpkgs.nixlore.dev> <71177.rc334922713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71177#discussion_r334923799
X-GitHub-Login: Taneb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/metamath/default.nix b/pkgs/development/interpreters/metamath/default.nix
> @@ -11,12 +11,18 @@ stdenv.mkDerivation {
>    # no permanent link. See discussion at

I've removed the comment, thanks for spotting it.
