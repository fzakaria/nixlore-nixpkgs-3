From: "mdesmedt" <mdesmedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: joplin-desktop: cannot manipulate clipboard
Date: Sun, 20 Dec 2026 15:39:09 +0000
Message-ID: <597420.c7889534238@nixpkgs.nixlore.dev>
In-Reply-To: <597420@nixpkgs.nixlore.dev>
References: <597420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/597420#issuecomment-7889534238
X-GitHub-Login: mdesmedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Joplin devs are currently working on upgrading to Electron v45.7.0: https://github.com/laurent22/joplin/pull/17389

They've already merged clipboard changes. But I have not verified that this would fix this issue in nixpkgs: https://github.com/laurent22/joplin/pull/17372
