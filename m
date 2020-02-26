From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rl-2003: mention python driver
Date: Wed, 26 Feb 2020 02:27:37 +0000
Message-ID: <80848.c591205206@nixpkgs.nixlore.dev>
In-Reply-To: <80848@nixpkgs.nixlore.dev>
References: <80848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80848#issuecomment-591205206
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did this
```
❯ git log --oneline -G'test(ing)?-python.nix' upstream/release-19.09..upstream/release-20.03 | wc -l                                                
269

# put the suggested subtractions https://github.com/NixOS/nixpkgs/pull/80848#issuecomment-590720704 in a text file

❯ cat --plain extra.txt | wc -l    
30

269 - 30 = 239
```

Though looking back, I still see multiple commits on one certain test.
So I'd either have to manually look through it some more, or perhaps I can just get away with saying how many commits?
