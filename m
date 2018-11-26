From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slang: respect TERMINFO_DIRS and ignore FHS paths
Date: Mon, 26 Nov 2018 19:44:21 +0000
Message-ID: <50976.c441772265@nixpkgs.nixlore.dev>
In-Reply-To: <50976@nixpkgs.nixlore.dev>
References: <50976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50976#issuecomment-441772265
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can, but don't have the time currently. I'm fairly sure upstream won't accept it as is since it's quite a break from their coding standards (whatever they may be) and likely disregards some compatibility issues which we don't care about because we don't run on obscure unix platforms.
