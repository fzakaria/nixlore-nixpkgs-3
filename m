From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Revert "http-parser: Broken on Pure Darwin"
Date: Sat, 08 Oct 2016 09:13:36 +0000
Message-ID: <17609.c252413580@nixpkgs.nixlore.dev>
In-Reply-To: <17609@nixpkgs.nixlore.dev>
References: <17609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17609#issuecomment-252413580
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is just removing the exception enough? There is also [a patch](https://github.com/NixOS/nixpkgs/blob/4356d0ccce176b8e13f4dd0a1a6a31cd88486b8f/pkgs/development/web/nodejs/no-xcode.patch) applied (cc @shlevy @svanderburg).

@retrry @the-kenny @copumpkin
