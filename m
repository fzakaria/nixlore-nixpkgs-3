From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] qt5: 5.12.7 -> 5.14.2
Date: Fri, 17 Jul 2020 13:11:54 +0000
Message-ID: <84232.c660099048@nixpkgs.nixlore.dev>
In-Reply-To: <84232@nixpkgs.nixlore.dev>
References: <84232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84232#issuecomment-660099048
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The commit I just pushed for `qttools` fixes `diffpdf`.

Edit: Also apparently fixes:

- `notepadqq`
- `qgroundcontrol`.
- `rockbox_utility`
- `rssguard` (build fixed, but the application needs wrappers)
- `smplayer`
- `smtube` (build fixed, but the application needs wrappers)
