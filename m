From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] weechat-autojoin: init at 0.3.1; weechat-text-item: init at 0.9
Date: Tue, 20 Aug 2019 16:27:33 +0000
Message-ID: <66786.c523091588@nixpkgs.nixlore.dev>
In-Reply-To: <66786@nixpkgs.nixlore.dev>
References: <66786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66786#issuecomment-523091588
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should probably download the scripts using fetchurl rather than adding them verbatim into nixpkgs.
