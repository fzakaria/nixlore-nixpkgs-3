From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacspeak: init at 51.0
Date: Tue, 12 May 2020 16:56:35 +0000
Message-ID: <73957.c627467568@nixpkgs.nixlore.dev>
In-Reply-To: <73957@nixpkgs.nixlore.dev>
References: <73957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73957#issuecomment-627467568
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `meta` attribute in this derivation was wrong, fixed in https://github.com/NixOS/nixpkgs/commit/a2ad2bad4876cab4447ab6d9b29193ffd8b073cf.

Also @Dema it seems like you are not in the maintainers list. If you want to maintain packages in nixpkgs please add yourself to the maintainers list & re-add yourself to the derivation in a follow-up PR.
