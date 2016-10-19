From: "mgkimsal" <mgkimsal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Gradle fails to run on 16.03
Date: Wed, 19 Oct 2016 18:14:31 +0000
Message-ID: <14596.c254896121@nixpkgs.nixlore.dev>
In-Reply-To: <14596@nixpkgs.nixlore.dev>
References: <14596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14596#issuecomment-254896121
X-GitHub-Login: mgkimsal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I hit this issue months ago, and _just_ hit it again today - same box, everything.

removing ~/.gradle doesn't help because the gradle binary doesn't get past initialization to even read ~/.gradle

What i noticed in my case today - I was running gradle from inside a 'screen' session.  Exiting out of screen and running from regular terminal - worked like a champ.  That may help point someone to a working solution, or bug tracking, or whatever.
