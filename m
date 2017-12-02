From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixpkgs does not evaluate
Date: Sat, 02 Dec 2017 14:17:37 +0000
Message-ID: <31884.c348694929@nixpkgs.nixlore.dev>
In-Reply-To: <31884@nixpkgs.nixlore.dev>
References: <31884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31884#issuecomment-348694929
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@manveru yes, except that it won't work for some packages (`sc2-headless`, as in example above)

```
sc2-headless = { description = false; name = false; };
```
