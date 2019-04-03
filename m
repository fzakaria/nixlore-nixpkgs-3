From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruby: fix cross-build
Date: Wed, 03 Apr 2019 18:38:02 +0000
Message-ID: <51842.c479609720@nixpkgs.nixlore.dev>
In-Reply-To: <51842@nixpkgs.nixlore.dev>
References: <51842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51842#issuecomment-479609720
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@immae I'm not using it with `bundlerEnv`, it's for providing `bundler` as an executable on the CLI, so the issue for me is the disappearance of `bundler`. Though, it might also be closely related to your issue, I just haven't really checked.
