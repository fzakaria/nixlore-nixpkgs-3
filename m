From: "tazjin" <tazjin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildRustPackage: fix regex for separating lib and bin
Date: Sun, 14 Oct 2018 14:08:52 +0000
Message-ID: <48020.c429629465@nixpkgs.nixlore.dev>
In-Reply-To: <48020@nixpkgs.nixlore.dev>
References: <48020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48020#issuecomment-429629465
X-GitHub-Login: tazjin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@timokau I think this backport hasn't made it into 18.09 yet - are you sure it'll trickle through from the staging branch? (the installation of `exa` for example is currently broken on stable)
