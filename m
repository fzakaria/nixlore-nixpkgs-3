From: "krofek" <krofek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Teamviewer daemon not running
Date: Tue, 24 Oct 2017 17:19:22 +0000
Message-ID: <30659.c339066097@nixpkgs.nixlore.dev>
In-Reply-To: <30659@nixpkgs.nixlore.dev>
References: <30659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30659#issuecomment-339066097
X-GitHub-Login: krofek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue was idiotic, sorry. I had to remove ~/.local/share/teamviewer*. Don't know if it was teamviewer or teamviewer12 dir. I think it was the later one. So i removed both. Then it started working again. Sorry for my idiocy and thank you for your time @fadenb
