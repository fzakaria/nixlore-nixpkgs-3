From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-install -I is broken
Date: Sun, 01 Oct 2017 16:41:22 +0000
Message-ID: <29986.c333389245@nixpkgs.nixlore.dev>
In-Reply-To: <29986@nixpkgs.nixlore.dev>
References: <29986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29986#issuecomment-333389245
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wild guess: nixos-install chroots to /mnt first, so the overlay would have to be in /mnt/tmp/overlay for it to work?
