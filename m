From: "jabranham" <jabranham@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] R: 3.6.1 -> 3.6.2
Date: Sun, 15 Dec 2019 18:35:24 +0000
Message-ID: <75587.c565834804@nixpkgs.nixlore.dev>
In-Reply-To: <75587@nixpkgs.nixlore.dev>
References: <75587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75587#issuecomment-565834804
X-GitHub-Login: jabranham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is the error on the aarch build: `running code in 'reg-tests-1d.R' ...make[3]: *** [Makefile.common:106: reg-tests-1d.Rout] Error 1`, which isn't especially useful without access to the reg-tests-1d.Rout file. I don't have an aarch64 machine to test this on. Does ofborg store that file somewhere I'm missing?
