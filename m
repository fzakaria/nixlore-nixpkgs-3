From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spotify: fix icons
Date: Mon, 01 Feb 2016 14:34:07 +0000
Message-ID: <12745.c177996129@nixpkgs.nixlore.dev>
In-Reply-To: <12745@nixpkgs.nixlore.dev>
References: <12745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12745#issuecomment-177996129
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As I see it, the icons could even be moved. Is there some kind of best practice for this?

There is not an established practice here that I know of. I would hesitate to move them because the paths could be hard-coded into Spotify. I say, symlink the icons and err on the side of saving (a tiny amount of) space.
