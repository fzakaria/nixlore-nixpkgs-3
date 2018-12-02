From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scilab-bin: adding application launchers
Date: Sun, 02 Dec 2018 06:00:03 +0000
Message-ID: <51363.c443484081@nixpkgs.nixlore.dev>
In-Reply-To: <51363@nixpkgs.nixlore.dev>
References: <51363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51363#issuecomment-443484081
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Largely used sed as I know how to use it, I don't know how to use substituteInPlace.

substituteInPlace usually looks like:

```bash
substituteInPlace file \
  --replace pattern replacement
```

Though it isn't a problem if you don't use it.
