From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.mox3: disabling tests
Date: Mon, 19 Aug 2019 14:54:51 +0000
Message-ID: <66930.r276616046@nixpkgs.nixlore.dev>
In-Reply-To: <66930@nixpkgs.nixlore.dev>
References: <66930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66930#pullrequestreview-276616046
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Personally, I see hydra actually running tests very helpful to spot breakages.

The test requirements don't look too weird - could we probably just add them to `checkInputs` and keep running tests?
