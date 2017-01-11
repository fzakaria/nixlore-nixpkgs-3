From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zsh-autosuggestions: init at 0.3.3
Date: Wed, 11 Jan 2017 06:00:10 +0000
Message-ID: <21792.c271785578@nixpkgs.nixlore.dev>
In-Reply-To: <21792@nixpkgs.nixlore.dev>
References: <21792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21792#issuecomment-271785578
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Weirdly enough, the hash didn't stay the same when I switched to fetchFromGitHub.

That's to be expected because fetchFromGitHub normalizes the timestamps in the archive in case Github chooses to rebuild the tarball.
