From: "kwohlfahrt" <kwohlfahrt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.black: 19.03b0 -> 19.10b0
Date: Sat, 09 Nov 2019 12:43:21 +0000
Message-ID: <73053.c552096658@nixpkgs.nixlore.dev>
In-Reply-To: <73053@nixpkgs.nixlore.dev>
References: <73053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73053#issuecomment-552096658
X-GitHub-Login: kwohlfahrt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jonringer could you have another look? With the proposed patches, none of the remaining failures look black-related. I will open a PR upstream for `portend`.

```
4 package failed to build:
datasette fava python38Packages.datasette python38Packages.pyls-black
```
