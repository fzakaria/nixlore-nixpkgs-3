From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] setup.sh: add dontConfigure
Date: Wed, 19 Jun 2019 15:30:31 +0000
Message-ID: <63520.c503610988@nixpkgs.nixlore.dev>
In-Reply-To: <63520@nixpkgs.nixlore.dev>
References: <63520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63520#issuecomment-503610988
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you don't mind I think I'll eliminate a lot of expressions doing

```
somethingPhase = ":";
```

and use the proper `dontPhase = true;`
