From: "emmanuelrosa" <emmanuelrosa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/transmission: allow prestart to create directories
Date: Fri, 06 Jul 2018 13:26:40 +0000
Message-ID: <42537.c403033763@nixpkgs.nixlore.dev>
In-Reply-To: <42537@nixpkgs.nixlore.dev>
References: <42537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42537#issuecomment-403033763
X-GitHub-Login: emmanuelrosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Modified smoke test to use a local copy of the torrent file instead of downloading from Debian's site. The download now fails for some reason; Using a local copy allows the test to run.
