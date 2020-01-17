From: "antoinerg" <antoinerg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python3Packages.dash: init at 1.8.0
Date: Fri, 17 Jan 2020 20:39:13 +0000
Message-ID: <77837.c575786657@nixpkgs.nixlore.dev>
In-Reply-To: <77837@nixpkgs.nixlore.dev>
References: <77837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77837#issuecomment-575786657
X-GitHub-Login: antoinerg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Please add tests (checkout from the github repos is preferable to no tets)

I am sorry to be such a newbie but can you expand on this @jonringer? Would the following be enough?
```nix
  # in lieu of proper tests
  pythonImportsCheck = [
    "dash"
  ];
```
Thank you for your patience
