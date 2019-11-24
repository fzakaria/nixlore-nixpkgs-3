From: "matthew-piziak" <matthew-piziak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Emacspeak
Date: Sun, 24 Nov 2019 21:57:12 +0000
Message-ID: <70261.c557932104@nixpkgs.nixlore.dev>
In-Reply-To: <70261@nixpkgs.nixlore.dev>
References: <70261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70261#issuecomment-557932104
X-GitHub-Login: matthew-piziak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @Dema! Thank you so much. I've tried installing it, and I get `emacspeak` and `espeak` in `/nix/store`, though not on my PATH. The `espeak` executable, when invoked directly, works as expected. Moreover, loading the `emacspeak-setup.el` leaves Emacs in a state of `buffer has no process` errors on most actions—presumably the ones that are supposed to create sounds. This feels like an issue where Emacs is not able to start and communicate with the `espeak` speech server.
