From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] services.plasma5: Update start menu with an activationScript
Date: Tue, 03 Jul 2018 13:46:05 +0000
Message-ID: <42910.c402162959@nixpkgs.nixlore.dev>
In-Reply-To: <42910@nixpkgs.nixlore.dev>
References: <42910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42910#issuecomment-402162959
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How about patching ```startkde``` instead? Then we don't need to resort to ```su```.
