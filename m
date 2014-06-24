From: "chaoflow" <chaoflow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cmake: setup-hook.sh bug fix.
Date: Tue, 24 Jun 2014 19:32:42 +0000
Message-ID: <3053.c47019612@nixpkgs.nixlore.dev>
In-Reply-To: <3053@nixpkgs.nixlore.dev>
References: <3053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3053#issuecomment-47019612
X-GitHub-Login: chaoflow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

-a is valid, but I can't find -v in the man page for test. configurePhase without $ looks suspicious, too.
