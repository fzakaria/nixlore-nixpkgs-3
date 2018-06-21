From: "ookhoi" <ookhoi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] google-authenticator-failed-to-use-libqrencode - use libqrencode 4
Date: Thu, 21 Jun 2018 18:14:09 +0000
Message-ID: <42337.c399196000@nixpkgs.nixlore.dev>
In-Reply-To: <42337@nixpkgs.nixlore.dev>
References: <42337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42337#issuecomment-399196000
X-GitHub-Login: ookhoi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit makes `google-authenticator` generates a QR code on the terminal again, and enables me to ssh into my NixOS with 2FA.
