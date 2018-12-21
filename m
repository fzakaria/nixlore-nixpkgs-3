From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deadbeef/plugins: add the waveform seekbar plugin
Date: Fri, 21 Dec 2018 14:00:29 +0000
Message-ID: <52617.c449395808@nixpkgs.nixlore.dev>
In-Reply-To: <52617@nixpkgs.nixlore.dev>
References: <52617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52617#issuecomment-449395808
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@suhr we use the trust-on-first-use model for most sources by specifying an incorrect checksum on the first use or using something like `nix-prefetch-url`.
