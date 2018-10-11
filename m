From: "emmanuelrosa" <emmanuelrosa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nerdfonts not installing
Date: Thu, 11 Oct 2018 01:16:29 +0000
Message-ID: <47921.c428784594@nixpkgs.nixlore.dev>
In-Reply-To: <47921@nixpkgs.nixlore.dev>
References: <47921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47921#issuecomment-428784594
X-GitHub-Login: emmanuelrosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, now on NixOS open `/etc/fonts/fonts.conf` and scroll to the bottom. You should have `<dir>` entries that look like this:

`<dir>/nix/store/8gn2b5vvlazg608cj1y5l4igp9rckmnq-dejavu-fonts-minimal-2.37</dir>`

Do you have such an entry for both fonts?
