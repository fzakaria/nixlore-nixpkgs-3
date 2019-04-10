From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Dlang update (ldc: 1.14.0 -> 1.15.0, dmd: 2.084.1 -> 2.085.1, dtools: 2.084.1 -> 2.085.1, dub: 1.13.0 -> 1.14.0)
Date: Wed, 10 Apr 2019 20:08:16 +0000
Message-ID: <59197.c481842836@nixpkgs.nixlore.dev>
In-Reply-To: <59197@nixpkgs.nixlore.dev>
References: <59197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59197#issuecomment-481842836
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, both machines are x86_64-linux. I just built  `ldc` again (on one machine) on top of d5cc30b721ea10bd01db69f465e505effba245ad without errors.  
Unfortunately I cannot reconstruct precisely which master commit the previous failures were based on - it was master around 7 hrs ago... 
So let's call that a transient issue and hope it doesn't reappear.
