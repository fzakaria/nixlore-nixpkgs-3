From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] scribusUnstable: fix build failure from poppler bump
Date: Tue, 15 Jan 2019 07:24:06 +0000
Message-ID: <53958.c454291788@nixpkgs.nixlore.dev>
In-Reply-To: <53958@nixpkgs.nixlore.dev>
References: <53958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53958#issuecomment-454291788
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like perhaps bumping scribus to more recent SVN revision might fix the build failures borg's encountering? (seems to contain fixes for poppler 0.72, so this fix would be needed as well)
