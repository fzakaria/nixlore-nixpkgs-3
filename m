From: "catern" <catern@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] public-inbox: init at 5a4caaca8f
Date: Tue, 11 Jun 2019 14:46:29 +0000
Message-ID: <61158.c500875292@nixpkgs.nixlore.dev>
In-Reply-To: <61158@nixpkgs.nixlore.dev>
References: <61158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61158#issuecomment-500875292
X-GitHub-Login: catern
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are a number of bugs fixed in master which are not in the "released versions", which are only ad-hoc anyway. I'm not able to use the released version due to the bugs, so I think that will apply to most users. Therefore we can package this snapshot of git, which also obsoletes most of the patches I was carrying. The only patches left are ones for sandbox issues.
