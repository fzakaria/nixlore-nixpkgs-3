From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mono: re-enable parallel building
Date: Thu, 07 Dec 2017 23:28:50 +0000
Message-ID: <32386.c350126579@nixpkgs.nixlore.dev>
In-Reply-To: <32386@nixpkgs.nixlore.dev>
References: <32386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32386#issuecomment-350126579
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

*Sigh* quite the drag. `mono44` isn't even *used* by anything so ideally I'd just nuke it; however, I have a new change that will simply disable parallel building on 4.4 branch instead.
