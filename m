From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mariadb: fix mytop script
Date: Mon, 22 Jul 2019 10:26:16 +0000
Message-ID: <64646.c513735004@nixpkgs.nixlore.dev>
In-Reply-To: <64646@nixpkgs.nixlore.dev>
References: <64646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64646#issuecomment-513735004
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lilyball Well this error isn't related to the Cylance problem. As far as anyone else reporting the issue I assume either `mytop` isn't used but anyone using nixpkgs, or this problem is/was a regression on all platforms. Given the nature of the fix I assume the former.

My fix works on `platforms.linux` but as mentioned I would rather not make the fix conditional on `platforms`.
