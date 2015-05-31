From: "pSub" <pSub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: openafs build broken
Date: Sun, 31 May 2015 16:11:03 +0000
Message-ID: <8083.c107213406@nixpkgs.nixlore.dev>
In-Reply-To: <8083@nixpkgs.nixlore.dev>
References: <8083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8083#issuecomment-107213406
X-GitHub-Login: pSub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After fixing the unclosed quote it fails for me in configure phase with 

```
configure: error: Couldn't guess your Linux version 2
```
