From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Remove myEnvFun
Date: Thu, 19 Jul 2018 08:59:30 +0000
Message-ID: <18315.c406206427@nixpkgs.nixlore.dev>
In-Reply-To: <18315@nixpkgs.nixlore.dev>
References: <18315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18315#issuecomment-406206427
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>Now, if there were a way to provide a list that meant "always build these, but don't install them",

`system.extraDependencies` I think?
