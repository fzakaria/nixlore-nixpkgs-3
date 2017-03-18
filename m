From: "winniequinn" <winniequinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iosevka: 1.4.2 -> 1.11.4
Date: Sat, 18 Mar 2017 21:43:24 +0000
Message-ID: <24019.c287577031@nixpkgs.nixlore.dev>
In-Reply-To: <24019@nixpkgs.nixlore.dev>
References: <24019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24019#issuecomment-287577031
X-GitHub-Login: winniequinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ndowens Right, but the issue is that the source does not contain font files: Only the release zips uploaded by the author contain font files. If I use `fetchFromGitHub`, I need all of the dependencies in order to build the fonts from scratch. If I use `fetchurl`, I can simply download the fonts that have already been built and tested.
