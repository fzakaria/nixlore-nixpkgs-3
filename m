From: "Vskilet" <Vskilet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] roundcube: 1.3.10 -> 1.4.0
Date: Sun, 10 Nov 2019 21:35:58 +0000
Message-ID: <73169.c552236875@nixpkgs.nixlore.dev>
In-Reply-To: <73169@nixpkgs.nixlore.dev>
References: <73169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73169#issuecomment-552236875
X-GitHub-Login: Vskilet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have an error at the moment on the Roundcube setup
```
Executing database schema update.
Updating database schema (2013011000)... [FAILED]
ERROR: Error in DDL upgrade 2013011000: [7] ERROR:  relation "rcsystem" already exists
Main process exited, code=exited, status=1/FAILURE
```
I'm going to look in detail tomorrow

Thanks for the PR
