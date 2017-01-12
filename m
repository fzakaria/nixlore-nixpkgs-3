From: "pSub" <pSub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sayonara player: init at 0.9.3
Date: Thu, 12 Jan 2017 17:51:16 +0000
Message-ID: <19509.c272232948@nixpkgs.nixlore.dev>
In-Reply-To: <19509@nixpkgs.nixlore.dev>
References: <19509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19509#issuecomment-272232948
X-GitHub-Login: pSub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just from looking at the error that @cryptix pasted, I guess that the program tries do an update of a sqlite database that is in nix-store and thus read-only.
