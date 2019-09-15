From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elm-language-server: init at 1.3.2
Date: Sun, 15 Sep 2019 16:33:03 +0000
Message-ID: <67866.c531579785@nixpkgs.nixlore.dev>
In-Reply-To: <67866@nixpkgs.nixlore.dev>
References: <67866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67866#issuecomment-531579785
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hi @nrdxp I just found this PR. Today I've opened another one - https://github.com/NixOS/nixpkgs/pull/68845. Currently we're using `elmPackages` namespace rather than sharing the `nodePackages` for elm related tooling. Probably it would be even better to use `development/tools/elm` in the future. Can you check that PR if it's fine with you so we can decide which one of the two to keep?
