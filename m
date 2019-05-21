From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Freeplane: init at 1.6.13
Date: Tue, 21 May 2019 00:47:20 +0000
Message-ID: <34752.c494198672@nixpkgs.nixlore.dev>
In-Reply-To: <34752@nixpkgs.nixlore.dev>
References: <34752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34752#issuecomment-494198672
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@razvan-panda the state of java in nixpkgs is rather unfortunate but if you intend to continue with this PR your best bet is to use the `-bin` release that upstream provides so you don't need to compile any jar files.

That being said... any motivation to continue with this PR?
