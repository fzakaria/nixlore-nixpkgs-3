From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] epiphany: 3.34.2 -> 3.34.3.1
Date: Mon, 06 Jan 2020 14:27:04 +0000
Message-ID: <77035.c571157218@nixpkgs.nixlore.dev>
In-Reply-To: <77035@nixpkgs.nixlore.dev>
References: <77035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77035#issuecomment-571157218
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Builds and runs. NEWS: 

- Try harder to avoid session data loss (#887)
- Reenable on-demand hardware acceleration (#932)
- Fix localization of reader mode preferences (#994)
- Security popover's per-website adblocker preference now actually works (!471)
- Fix search provider crash when there are no bookmarks (!510)
- Disable Search the Web in application mode
- Fix crashes on web app creation dialog
