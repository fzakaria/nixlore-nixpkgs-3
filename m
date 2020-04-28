From: "jpotier" <jpotier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gpg fails to use yubikey
Date: Tue, 28 Apr 2020 05:52:10 +0000
Message-ID: <85127.c620395903@nixpkgs.nixlore.dev>
In-Reply-To: <85127@nixpkgs.nixlore.dev>
References: <85127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85127#issuecomment-620395903
X-GitHub-Login: jpotier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can also confirm that it works now on unstable. I'm on `20.09pre222973.7c399a4ee08 (Nightingale)`, which includes 6673a49. Successfully disabled pcscd daemon.
