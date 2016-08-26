From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go: add 1.7 compiler
Date: Fri, 26 Aug 2016 10:36:31 +0000
Message-ID: <17805.c242696109@nixpkgs.nixlore.dev>
In-Reply-To: <17805@nixpkgs.nixlore.dev>
References: <17805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17805#issuecomment-242696109
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just noticed, one thing that's missing is to switch the default goBuildPackage to using go 1.7. All the go packages are still being compiled with 1.6
