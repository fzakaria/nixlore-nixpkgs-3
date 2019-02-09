From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.notedown: init at 1.5.1
Date: Sat, 09 Feb 2019 11:33:44 +0000
Message-ID: <55284.r201860202@nixpkgs.nixlore.dev>
In-Reply-To: <55284@nixpkgs.nixlore.dev>
References: <55284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55284#pullrequestreview-201860202
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No need to use `stdenv`, just use `lib`.

Also, please make sure to add appropriate `checkPhase`s or, if there are no tests, set `doCheck = false` and add a comment with the reason.
