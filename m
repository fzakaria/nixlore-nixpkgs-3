From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lilypond{,-unstable}: fails to find essential fonts
Date: Mon, 21 Dec 2026 22:53:38 +0000
Message-ID: <475517.c7929385975@nixpkgs.nixlore.dev>
In-Reply-To: <475517@nixpkgs.nixlore.dev>
References: <475517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/475517#issuecomment-7929385975
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* fix in #605748. Confusingly even an empty list of fonts seems to avoid the error, so I just set that as the default.
