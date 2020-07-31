From: "solna86" <solna86@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Startx displayManager doesn't pass xserverArgs to X
Date: Fri, 31 Jul 2020 20:10:47 +0000
Message-ID: <80198.c667331713@nixpkgs.nixlore.dev>
In-Reply-To: <80198@nixpkgs.nixlore.dev>
References: <80198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80198#issuecomment-667331713
X-GitHub-Login: solna86
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@doronbehar Thanks. That's one issue, but there are multiple issues within the `startx` script provided by upstream leading to the issue we are experiencing. I've detailed them in a new open issue:

https://github.com/NixOS/nixpkgs/issues/94375
