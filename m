From: "rushmorem" <rushmorem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cockroachdb: beta-20160915 -> beta-20160929
Date: Sat, 01 Oct 2016 14:33:24 +0000
Message-ID: <19111.rc81451104@nixpkgs.nixlore.dev>
In-Reply-To: <19111.rc81445946@nixpkgs.nixlore.dev>
References: <19111@nixpkgs.nixlore.dev> <19111.rc81445946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19111#discussion_r81451104
X-GitHub-Login: rushmorem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/cockroachdb/deps.nix b/pkgs/servers/sql/cockroachdb/deps.nix
> @@ -95,17 +95,17 @@
>      fetch = {
>        type = "git";
>        url = "https://github.com/cockroachdb/cockroach";

@kamilchm I used version `1.1.0`. I hadn't noticed there is new release. Thanks!
