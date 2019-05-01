From: "alexarice" <alexarice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bemenu: init at 0.1.0
Date: Wed, 01 May 2019 19:32:40 +0000
Message-ID: <60661.c488389443@nixpkgs.nixlore.dev>
In-Reply-To: <60661@nixpkgs.nixlore.dev>
References: <60661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60661#issuecomment-488389443
X-GitHub-Login: alexarice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you write
```
pname = "bemenu";
version = "0.1.0";
```
then it automatically sets `name = ${pname}-${version}`
It doesn't really change anything, it's just a bit neater
