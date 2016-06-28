From: "vandenoever" <vandenoever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] kdepim: init at 16.04.2
Date: Tue, 28 Jun 2016 15:02:52 +0000
Message-ID: <16537.c229077308@nixpkgs.nixlore.dev>
In-Reply-To: <16537@nixpkgs.nixlore.dev>
References: <16537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16537#issuecomment-229077308
X-GitHub-Login: vandenoever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ttuegel there are even still tarballs. The QtWebKit tarball is even listed in srcs.nix. So you're fine with restoring qtwebkit and kf5webkit? I'm asking because you removed them, probably hoping we could get by with only one browser implementation.
