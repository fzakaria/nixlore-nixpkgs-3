From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unstable channel hasn't updated in a week
Date: Fri, 26 Feb 2016 09:37:28 +0000
Message-ID: <13439.c189191269@nixpkgs.nixlore.dev>
In-Reply-To: <13439@nixpkgs.nixlore.dev>
References: <13439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13439#issuecomment-189191269
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nixpkgs:unstable as well. EDIT: it's just waiting for a few thousand darwin jobs to finish.

I really hate how often we have to restart tests; they seem to just time out, presumably because there is too high load on the build slave at that moment.
