From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] gnomeExtensions.drop-down-terminal: init at v24
Date: Mon, 30 Sep 2019 00:26:01 +0000
Message-ID: <69834.c536357060@nixpkgs.nixlore.dev>
In-Reply-To: <69834@nixpkgs.nixlore.dev>
References: <69834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69834#issuecomment-536357060
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ericdallo Likely, it's the easiest route. It also appears you're working directly on the `release-19.03` branch and not a feature one.

Best to do
```
git checkout upstream/master
git checkout -b some-branch-name
```
