From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KDE/Plasma: support spellchecking / dictionaries
Date: Mon, 11 May 2020 14:25:15 +0000
Message-ID: <26654.c626734025@nixpkgs.nixlore.dev>
In-Reply-To: <26654@nixpkgs.nixlore.dev>
References: <26654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26654#issuecomment-626734025
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, this is still a problem. It seems like we should disable hunspell and use aspell, which is configured correctly in NixOS.
