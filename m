From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Grsecurity does not work in virtualbox
Date: Tue, 14 Apr 2015 18:03:20 +0000
Message-ID: <6905.c93000981@nixpkgs.nixlore.dev>
In-Reply-To: <6905@nixpkgs.nixlore.dev>
References: <6905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6905#issuecomment-93000981
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hrm, last time I tried this in vbox the problem was `GRKERNSEC_RANDSTACK`, which messed things up. I'll look into this one, thanks.
