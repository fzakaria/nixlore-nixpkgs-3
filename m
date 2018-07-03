From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] pythonPackages.cvxopt: fix transient test failure
Date: Tue, 03 Jul 2018 16:01:46 +0000
Message-ID: <42918.c402208395@nixpkgs.nixlore.dev>
In-Reply-To: <42918@nixpkgs.nixlore.dev>
References: <42918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42918#issuecomment-402208395
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good to know `sage.lib` fits ofBorgs timelimit :)

Apparently the cause for the error made no sense because it was not actually the cause of the error (see sage ofBorg log). It did fix it locally for me though, so probably some transient error. I'll have to investigate.
