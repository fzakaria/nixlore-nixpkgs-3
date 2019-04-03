From: "C37H40O9" <C37H40O9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskellPackages.purescript fails to build
Date: Wed, 03 Apr 2019 18:27:14 +0000
Message-ID: <56025.c479605724@nixpkgs.nixlore.dev>
In-Reply-To: <56025@nixpkgs.nixlore.dev>
References: <56025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56025#issuecomment-479605724
X-GitHub-Login: C37H40O9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Have the same issue, build fails with the message:
```
Setup: Encountered missing dependencies:
base >=4.2 && <4.11
```
Installed base version - 4.11.1
