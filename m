From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] all-packages: Just refer to `self`, not `super`, or `res`
Date: Mon, 04 Feb 2019 18:23:16 +0000
Message-ID: <55097.c460356379@nixpkgs.nixlore.dev>
In-Reply-To: <55097@nixpkgs.nixlore.dev>
References: <55097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55097#issuecomment-460356379
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@danbst, it can still be used as an overlay with a tiny wrapper function that throws away `super`.

@roberth OK. But I'd like to define `res` as pkgs as soon as possible, and deprecate `super` too. When was `super` even added?
