From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: STMonadTrans fails to build
Date: Thu, 10 Nov 2016 12:14:10 +0000
Message-ID: <20309.c259675364@nixpkgs.nixlore.dev>
In-Reply-To: <20309@nixpkgs.nixlore.dev>
References: <20309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20309#issuecomment-259675364
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Have you reported the problem upstream? Is there something about the way the software is packaged that causes the test to fail? Otherwise, I don't know that there's much to be done here, beyond perhaps disabling the test (possibly a bad idea if the test failure reflects an actual bug).
