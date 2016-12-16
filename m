From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Separate truely top-level code from per-bootstrapping-stage code
Date: Fri, 16 Dec 2016 16:05:20 +0000
Message-ID: <21209.c267627742@nixpkgs.nixlore.dev>
In-Reply-To: <21209@nixpkgs.nixlore.dev>
References: <21209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21209#issuecomment-267627742
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh this is my own vison, if you will :). If you see how I split `top-level/default.nix` into `top-level/stage.nix` in #15043, this is moving things around to further that distinction.
