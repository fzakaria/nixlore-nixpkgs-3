From: "alexbakker" <alexbakker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Various software refuses to bind to it's listenaddress
Date: Tue, 15 Oct 2019 08:13:10 +0000
Message-ID: <71106.c542094377@nixpkgs.nixlore.dev>
In-Reply-To: <71106@nixpkgs.nixlore.dev>
References: <71106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71106#issuecomment-542094377
X-GitHub-Login: alexbakker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would personally much rather have the option to have networkd not touch any network interfaces by default, except for the ones that have a config in ``configuration.nix``.
