From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] root: 6.09.02 -> 6.10.00
Date: Sat, 24 Jun 2017 17:13:58 +0000
Message-ID: <26795.c310851522@nixpkgs.nixlore.dev>
In-Reply-To: <26795@nixpkgs.nixlore.dev>
References: <26795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26795#issuecomment-310851522
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

does not build in a sandbox, because it downloads TBB while installing::

```
Scanning dependencies of target TBB            
[  0%] Creating directories for 'TBB'          
[  0%] Performing download step (download, verify and extract) for 'TBB'
```
