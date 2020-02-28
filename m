From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fix OfBorg CI
Date: Fri, 28 Feb 2020 23:35:15 +0000
Message-ID: <81334.c592778081@nixpkgs.nixlore.dev>
In-Reply-To: <81334@nixpkgs.nixlore.dev>
References: <81334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81334#issuecomment-592778081
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

well, this is annoying... darwin fails due to large out path

EDIT: actually, it was just the warning, the actual error was that stack is marked as broken, but also listed as a required job for release.nix
