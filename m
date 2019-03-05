From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.gcovr: Fix build
Date: Tue, 05 Mar 2019 07:27:36 +0000
Message-ID: <56851.r210524915@nixpkgs.nixlore.dev>
In-Reply-To: <56851@nixpkgs.nixlore.dev>
References: <56851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56851#pullrequestreview-210524915
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Didn't see any tests being ran so they should be disabled
```
doCheck = false;
```

Or change the source to github and try to enable them.
