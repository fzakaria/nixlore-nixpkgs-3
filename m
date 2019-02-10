From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mailman-rss: init at 0.2.4
Date: Sun, 10 Feb 2019 21:44:02 +0000
Message-ID: <55534.c462177203@nixpkgs.nixlore.dev>
In-Reply-To: <55534@nixpkgs.nixlore.dev>
References: <55534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55534#issuecomment-462177203
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I'm not mistaken, this is never imported as a Python library und should thus use `buildPythonApplication` and be moved to `all-packages.nix`.
