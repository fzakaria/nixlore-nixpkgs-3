From: "the-kenny" <the-kenny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go: Adding a derivation for the 1.8 Go compiler
Date: Sun, 05 Mar 2017 22:57:36 +0000
Message-ID: <23122.c284270575@nixpkgs.nixlore.dev>
In-Reply-To: <23122@nixpkgs.nixlore.dev>
References: <23122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23122#issuecomment-284270575
X-GitHub-Login: the-kenny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ixmatus No the one liner is fine :) I just think it's beneficial to follow the usual `go: 1.7 -> 1.8` or scheme. However, it's a bit tricky here as we're introducing `pkgs.go_1_8` and at the same time setting `pkgs.go` to it. 
In hindsight the current commit message sounds fine to me after all.
