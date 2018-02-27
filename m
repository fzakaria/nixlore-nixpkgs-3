From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Android Cross compilation
Date: Tue, 27 Feb 2018 23:04:30 +0000
Message-ID: <35451.c369059349@nixpkgs.nixlore.dev>
In-Reply-To: <35451@nixpkgs.nixlore.dev>
References: <35451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35451#issuecomment-369059349
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed and minimized the flags. @shlevy I'm going to document in a follow-up PR; It's possible I'll want to tweak how such ad-hoc attributes are used for a bit too, so the `lib/systems/examples.nix` example is probably a better stable interface for practical users anyways.
