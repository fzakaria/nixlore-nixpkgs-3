From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Chromium update on NixOS 17.09 breaks Ctrl-C (copy)
Date: Wed, 11 Apr 2018 07:43:48 +0000
Message-ID: <37314.c380359186@nixpkgs.nixlore.dev>
In-Reply-To: <37314@nixpkgs.nixlore.dev>
References: <37314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37314#issuecomment-380359186
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pbogdan Thanks. Interesting, and makes some sense — a restrictive sandbox might assume that there is no reason to do X where X is the default output of gcc6 and gcc7 has another approach.

Given the impeding ending life of 17.09 I am unlikely to commit a fix like that myself, and also very likely to merge such a PR if pinged.
