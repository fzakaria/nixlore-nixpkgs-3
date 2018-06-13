From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.cmd2: 0.8.0 -> 0.9.1
Date: Wed, 13 Jun 2018 22:34:14 +0000
Message-ID: <41934.c397109536@nixpkgs.nixlore.dev>
In-Reply-To: <41934@nixpkgs.nixlore.dev>
References: <41934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41934#issuecomment-397109536
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ipython does the same:

```
ipython = if isPy27 then self.ipython_5 else self.ipython_6;
```
