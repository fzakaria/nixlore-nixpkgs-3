From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ibus-typing-booster: init at 2.1.1
Date: Tue, 18 Sep 2018 16:44:02 +0000
Message-ID: <46779.c422465442@nixpkgs.nixlore.dev>
In-Reply-To: <46779@nixpkgs.nixlore.dev>
References: <46779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46779#issuecomment-422465442
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jtojnar you're right. I patched the script which reads hunspell dirs, so now it looks in the environment.

I ensured that it's possible to override the unwrapped package easily and the wrapped one loads the specified hunspell dictionaries.
