From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [19.09] Unable to start kodi on aarch64 (rasbpberry pi 4)
Date: Fri, 10 Apr 2020 02:47:11 +0000
Message-ID: <84872.c611850476@nixpkgs.nixlore.dev>
In-Reply-To: <84872@nixpkgs.nixlore.dev>
References: <84872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/84872#issuecomment-611850476
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On master we have support for it I believe https://github.com/NixOS/nixpkgs/pull/75697.
We can try to backport these commits to 20.03, which will have this working.
