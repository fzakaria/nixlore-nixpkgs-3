From: "Anton-Latukha" <Anton-Latukha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mumble with pulseaudio fails to build
Date: Mon, 15 Apr 2019 22:34:01 +0000
Message-ID: <59644.c483443452@nixpkgs.nixlore.dev>
In-Reply-To: <59644@nixpkgs.nixlore.dev>
References: <59644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59644#issuecomment-483443452
X-GitHub-Login: Anton-Latukha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Spitballing:
Back in a day I saw that Mumble was not compiling, and not working with Pulseaudio.
I had to make Pulseaudio run system service as root, as you did.
And had used Git Mumble version:
https://github.com/Anton-Latukha/rogue-nixos/blob/a4cbeac6f082e9b18c89521c24b8ba0b482f370b/derivations.nix#L278-L281
