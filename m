From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] scopes: init
Date: Mon, 04 May 2020 15:53:05 +0000
Message-ID: <61209.c623547475@nixpkgs.nixlore.dev>
In-Reply-To: <61209@nixpkgs.nixlore.dev>
References: <61209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61209#issuecomment-623547475
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@GrahamcOfBorg eval
@GrahamcOfBorg build scopes

Not sure what the exact current status of this is, but some feedback I see at first glance:
* the commits should be rebased into one per nix file
* PR title should be renamed to ~ ``scopes: init at 2019.06.13`` (similar for the scopes init commit)
* Disable aarch64 platform (e.g. in meta: ``platforms = [ "x86_64-linux" ... ];`` (should also include Darwin, I think??)
