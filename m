From: "alexeymuranov" <alexeymuranov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: A per-user configuration.nix
Date: Sat, 04 Feb 2017 16:39:38 +0000
Message-ID: <3990.c277457978@nixpkgs.nixlore.dev>
In-Reply-To: <3990@nixpkgs.nixlore.dev>
References: <3990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3990#issuecomment-277457978
X-GitHub-Login: alexeymuranov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat, it turned out that in my case it was enough to set  `programs.bash.enableCompletion = true`.
