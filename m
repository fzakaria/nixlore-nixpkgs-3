From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: coredns: How to handle manual deps in parallel to vendored deps
Date: Mon, 21 Jan 2019 09:54:37 +0000
Message-ID: <54369.c456013178@nixpkgs.nixlore.dev>
In-Reply-To: <54369@nixpkgs.nixlore.dev>
References: <54369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54369#issuecomment-456013178
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You could try to add those dependencies to the `Gopkg` file and then use `dep2nix`.
If that works, just make a fork with the extended `Gopkg` file and leave a comment in our nix file for the next person to update.
