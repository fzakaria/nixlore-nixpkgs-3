From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustc: 1.30.1 -> 1.31.0
Date: Wed, 12 Dec 2018 17:08:21 +0000
Message-ID: <51632.c446665459@nixpkgs.nixlore.dev>
In-Reply-To: <51632@nixpkgs.nixlore.dev>
References: <51632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51632#issuecomment-446665459
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is a manual task. Currently staging-next is under stabilization: https://github.com/NixOS/nixpkgs/pull/51444
This pull request is not included there, so it will be in the next round.
If you want to use rustc right now, you can use either the mozilla-overlay,
rustup or override `rustc.src` in your packageOverrides/overlay.
