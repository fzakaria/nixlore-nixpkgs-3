From: "costrouc" <costrouc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openmpi: patch for legitimate zero size messages
Date: Mon, 04 Apr 2016 15:59:50 +0000
Message-ID: <14445.c205367198@nixpkgs.nixlore.dev>
In-Reply-To: <14445@nixpkgs.nixlore.dev>
References: <14445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14445#issuecomment-205367198
X-GitHub-Login: costrouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The error was "The log length has exceeded the limit of 4 MB (this usually means that the test suite is raising the same exception over and over)."

Should I turn down the verbosity of tests and compiling? (not sure how to do)

It is also building the mpi4py package which it does not depend on why is that? (At least what I saw from the logs)
