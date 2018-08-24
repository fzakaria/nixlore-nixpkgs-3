From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] todoman: init at 3.4.0
Date: Fri, 24 Aug 2018 22:32:38 +0000
Message-ID: <45570.c415899467@nixpkgs.nixlore.dev>
In-Reply-To: <45570@nixpkgs.nixlore.dev>
References: <45570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45570#issuecomment-415899467
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@leenaars the eval ssue was that `glibcLocales` doesn't exist on Darwin. I limited platforms to linux.
@GrahamcOfBorg build todoman
