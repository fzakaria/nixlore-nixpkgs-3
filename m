From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/iperf: Init the module
Date: Thu, 06 Sep 2018 10:26:06 +0000
Message-ID: <44134.c419044211@nixpkgs.nixlore.dev>
In-Reply-To: <44134@nixpkgs.nixlore.dev>
References: <44134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44134#issuecomment-419044211
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get bitten by the "man iperf" that doesn't work after a nix-shell -p iperf (it is man iperf3). Also with iperf you don't know which one you are running (flags are similar) while the codebases are completely different. And it seems iperf2 development resumed. As I work with both I tend to appreciate an accurate naming but don't mind me. The PR has been there long enough. In worst case, I can alias it ;)
