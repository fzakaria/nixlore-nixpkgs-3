From: "rebeka-catalina" <rebeka-catalina@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Undefined variable 'placeholder' after pipewire cleanup
Date: Sun, 01 Apr 2018 12:13:17 +0000
Message-ID: <38285.c377782507@nixpkgs.nixlore.dev>
In-Reply-To: <38285@nixpkgs.nixlore.dev>
References: <38285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38285#issuecomment-377782507
X-GitHub-Login: rebeka-catalina
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On 2018.04.01, Daiderd Jordan wrote:
> Only the user channel is nixpkgs-unstable, right? See https://gist.github.com/grahamc/c60578c6e6928043d29a427361634df6#which-channel-is-right-for-me

I once created a seperate channel as user, but this happened
accidentally so then I deleted the symlink from
~/.nix-defexpr/ to only use one channel.

``
# nix-channel --list
nixpkgs https://nixos.org/channels/nixpkgs-unstable
``
