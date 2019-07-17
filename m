From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Fix 8 python packages in python-unstable
Date: Wed, 17 Jul 2019 14:36:42 +0000
Message-ID: <64952.c512283471@nixpkgs.nixlore.dev>
In-Reply-To: <64952@nixpkgs.nixlore.dev>
References: <64952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64952#issuecomment-512283471
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@costrouc Essentially

Original commit
```
pythonPackages.jsonschema: 2.6.0 -> 3.0.1
```

"Please drop x input not needed" on jsonschema

```
pythonPackages.jsonschema: drop x input
```

Or even just a fixup! commit.
Is it uncommon for people to do this?
