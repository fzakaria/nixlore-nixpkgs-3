From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pagmo2, pythonPackages.pygmo refactor fix broken packages
Date: Wed, 12 Dec 2018 10:56:25 +0000
Message-ID: <51399.c446546576@nixpkgs.nixlore.dev>
In-Reply-To: <51399@nixpkgs.nixlore.dev>
References: <51399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51399#issuecomment-446546576
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dotlambda I prefer your solution because it does not use bare cmake commands and instead rely on our cmake support hooks.
