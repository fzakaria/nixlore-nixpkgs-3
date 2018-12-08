From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pantheon: init at 5.0
Date: Sat, 08 Dec 2018 13:47:07 +0000
Message-ID: <48637.c445460500@nixpkgs.nixlore.dev>
In-Reply-To: <48637@nixpkgs.nixlore.dev>
References: <48637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48637#issuecomment-445460500
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

a8ea9ad84fcb8c24a0eb24f21ae8f2743c0e482d resolves the sound theme issue for me.

Realized about maybe a months ago that `elementary-sound-theme` inherits `freedesktop-sound-theme`,  so we needed that theme as well. 
Though doing that wasn't resolving the issue for me in a vm so I moved on to something else.
