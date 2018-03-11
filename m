From: "mbakke" <mbakke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rofi: add `theme` option
Date: Sun, 11 Mar 2018 14:58:52 +0000
Message-ID: <36785.c372121637@nixpkgs.nixlore.dev>
In-Reply-To: <36785@nixpkgs.nixlore.dev>
References: <36785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36785#issuecomment-372121637
X-GitHub-Login: mbakke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Theme is probably the most used rofi tweak, so I think having a special provision for it is OK. This change allow downstreams or even Nixpkgs to ship a default theme with Rofi, and is more "natural" for end users than calling `writeScriptBin` or similar.

So LGTM.
