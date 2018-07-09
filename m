From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [wip] Remove binary blobs
Date: Mon, 09 Jul 2018 18:54:42 +0000
Message-ID: <43263.c403583878@nixpkgs.nixlore.dev>
In-Reply-To: <43263@nixpkgs.nixlore.dev>
References: <43263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43263#issuecomment-403583878
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmmm... Maybe this is a good chance to make the source-based versions better? Besides branding, there should be no reason we cannot build binaries just as good as Mozilla's on Nix infrastructure. Binary blobs are just never going to be as portable as a Nix .drv.
