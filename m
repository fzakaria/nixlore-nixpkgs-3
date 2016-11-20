From: "vandenoever" <vandenoever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] kmail: init at 17.04.0
Date: Sun, 20 Nov 2016 20:51:13 +0000
Message-ID: <20576.c261804708@nixpkgs.nixlore.dev>
In-Reply-To: <20576@nixpkgs.nixlore.dev>
References: <20576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20576#issuecomment-261804708
X-GitHub-Login: vandenoever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've done my testing with `nix-env -f. -iA kde5.kdepim` which if I understand correctly should be fine.

I'm also seeing that mariadb error (#20585) when first starting akonadi (via kmail). Some akonadi functionality like storing calendar items (korganizer), addresses (kaddressbook) and notes (knotes) works fine.

On my normal install kmail starts but shows no messages. On a clean desktop, kmail crashes on startup (but the initial config dialog does show).
