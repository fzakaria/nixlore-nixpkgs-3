From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpdas: 0.4.4 -> 0.4.5
Date: Tue, 27 Feb 2018 15:33:50 +0000
Message-ID: <35876.c368918449@nixpkgs.nixlore.dev>
In-Reply-To: <35876@nixpkgs.nixlore.dev>
References: <35876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35876#issuecomment-368918449
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@taketwo You would need to have the nixpkgs repository on your computer, then you can checkout my branch `auto-update/mpdas-0.4.4-to-0.4.5` from git@github.com:ryantm/nixpkgs and run `nix-build -A mpdas` and then look at what is in the `./result` directory. Let me know if you have any more questions about that!
