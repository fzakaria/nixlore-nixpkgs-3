From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] build-fhs-userenv: change to using bubblewrap over chrootenv
Date: Fri, 31 Jul 2020 13:26:57 +0000
Message-ID: <55973.c667118991@nixpkgs.nixlore.dev>
In-Reply-To: <55973@nixpkgs.nixlore.dev>
References: <55973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55973#issuecomment-667118991
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did some rebase magic to do just that in a transparent manner https://github.com/Atemu/nixpkgs/tree/buildFHSUserEnvBw  
I also ported three of the FHS packages that I know work fine.

Should I open a new PR?

Once we've ported all packages over, we can simply rename the function to the old name. This name should be temporary.
