From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python: reduce closure sizes by not installing tests
Date: Thu, 14 Jan 2016 09:36:11 +0000
Message-ID: <12379.c171585993@nixpkgs.nixlore.dev>
In-Reply-To: <12379@nixpkgs.nixlore.dev>
References: <12379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12379#issuecomment-171585993
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One way to make this happen is to use test runner to collect tests for us and those files should be deleted. The problem is, how to really hook into the different test runners. On second thought, they all have the same maching mechanism so using only one should suffice.
