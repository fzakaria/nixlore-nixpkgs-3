From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Additional travis checks
Date: Tue, 03 May 2016 09:44:52 +0000
Message-ID: <15118.c216481909@nixpkgs.nixlore.dev>
In-Reply-To: <15118@nixpkgs.nixlore.dev>
References: <15118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15118#issuecomment-216481909
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure about this. I'm +1 in general, but then it takes 9min just to "setup" the build and do the checks now. Also it's using 2k out of 10k log lines. This will catch some errors with manual builds, but it will also make more builds fail due to resource limits (build time run, log file limit).

Just another reason why travis-ci is not our best bet on the long run.
