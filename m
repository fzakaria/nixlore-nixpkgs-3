From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Introducing NetBSD userland
Date: Tue, 08 May 2018 22:59:25 +0000
Message-ID: <38822.c387568846@nixpkgs.nixlore.dev>
In-Reply-To: <38822@nixpkgs.nixlore.dev>
References: <38822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38822#issuecomment-387568846
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dtzWill Have you been able to compare musl-getent & netbsd.getent? I think they are close but depending on your use case may have some differences.

Anyway I would like to start looking into using some of the netbsd stuff in the wider nixpkgs. Has it been working properly for you since? I've committed a few different changes that I think have hit master by now.
