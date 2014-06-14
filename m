From: "aristidb" <aristidb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: llvmGeneralPure fails to build
Date: Sat, 14 Jun 2014 22:28:54 +0000
Message-ID: <2939.c46101356@nixpkgs.nixlore.dev>
In-Reply-To: <2939@nixpkgs.nixlore.dev>
References: <2939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2939#issuecomment-46101356
X-GitHub-Login: aristidb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Work-around:

```
noHaddock = true;
```
