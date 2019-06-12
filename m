From: "ivan" <ivan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] minecraft-overviewer: init at 0.14.40
Date: Wed, 12 Jun 2019 17:44:33 +0000
Message-ID: <62949.c501382328@nixpkgs.nixlore.dev>
In-Reply-To: <62949@nixpkgs.nixlore.dev>
References: <62949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62949#issuecomment-501382328
X-GitHub-Login: ivan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On the map I tested, I see that error at the end of the first run on a new output directory.

If upstream has no fix yet, I would suggest patching the software to make it nix store-compatible.
