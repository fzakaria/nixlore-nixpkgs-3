From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Problem with deps in build-bazel-package
Date: Wed, 25 Nov 2020 02:15:11 +0000
Message-ID: <87922.c733418052@nixpkgs.nixlore.dev>
In-Reply-To: <87922@nixpkgs.nixlore.dev>
References: <87922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/87922#issuecomment-733418052
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I never got around to fixing up the rest of the tree to use fetchConfigured = true;

I think it probably makes sense to just swap the default to true and see if anything breaks - I'll make a PR for that now.
