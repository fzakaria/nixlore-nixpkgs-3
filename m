From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] electron: add 6.x version
Date: Fri, 09 Aug 2019 17:06:21 +0000
Message-ID: <66397.r273257604@nixpkgs.nixlore.dev>
In-Reply-To: <66397@nixpkgs.nixlore.dev>
References: <66397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66397#pullrequestreview-273257604
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

You need to add an `electron_6` attribute to `all-packages.nix`
And you commit message should be
```
electron_6: init at 6.0.1
```

An aside, I think at some point we should change the default electron version?
(not asking for that in this PR)
