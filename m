From: "fmthoma" <fmthoma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] i3-gaps: init at 4.12
Date: Thu, 02 Jun 2016 21:48:07 +0000
Message-ID: <15917.c223433056@nixpkgs.nixlore.dev>
In-Reply-To: <15917@nixpkgs.nixlore.dev>
References: <15917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15917#issuecomment-223433056
X-GitHub-Login: fmthoma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed. Seems like some file permissions are wrong, maybe missing an executable flag. Interesting enough that it used to compile perfectly on my machine as well as a VM. Also it seems odd since this part of the build is not changed between vanilla i3wm and the fork.
Is there some way to inspect the travis build artifacts in order to locate the problem?
