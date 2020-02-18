From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.pillow: 6.2.1 -> 7.1.2
Date: Tue, 18 Feb 2020 00:02:47 +0000
Message-ID: <77714.c587209093@nixpkgs.nixlore.dev>
In-Reply-To: <77714@nixpkgs.nixlore.dev>
References: <77714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77714#issuecomment-587209093
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it kept freezing due to nipype halting on python3.8 tests (so the review would never complete). Now this is hitting an error with nix-review
