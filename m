From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Refactor Agda build support
Date: Wed, 20 May 2015 16:04:41 +0000
Message-ID: <7769.c103940607@nixpkgs.nixlore.dev>
In-Reply-To: <7769@nixpkgs.nixlore.dev>
References: <7769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7769#issuecomment-103940607
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Replace `builtins.hasAttr` with `?`. Also, on my machine it now no longer attempt to rebuild Agda, so hopefully travis won't try either and the tests will finish.
