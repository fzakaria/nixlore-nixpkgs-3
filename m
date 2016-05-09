From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arduino: 1.0.6 -> 1.6.6
Date: Mon, 09 May 2016 18:04:41 +0000
Message-ID: <15310.c217941429@nixpkgs.nixlore.dev>
In-Reply-To: <15310@nixpkgs.nixlore.dev>
References: <15310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15310#issuecomment-217941429
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@orbekk: I have chroot builds enabled (nix.useChroot = true in configuration.nix). If you can fix the builder to not download that file, or probably better still -- pre-download it with nix, that be great.
