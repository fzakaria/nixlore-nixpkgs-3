From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] dockerTools: fix export
Date: Wed, 29 Sep 2021 07:45:30 +0000
Message-ID: <80068.c929924440@nixpkgs.nixlore.dev>
In-Reply-To: <80068@nixpkgs.nixlore.dev>
References: <80068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80068#issuecomment-929924440
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The test suits (extended with the export image test) passes.

Before 1a0edf1, the new test for exportImage didn't pass because it still wrote a directory. I've fixed it in order to run the tests for my other changes. Do you agree with the fix?
