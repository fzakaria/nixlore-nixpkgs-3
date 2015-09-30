From: "a1russell" <a1russell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dwarf-fortress: add dfhack
Date: Wed, 30 Sep 2015 14:21:20 +0000
Message-ID: <10082.c144426778@nixpkgs.nixlore.dev>
In-Reply-To: <10082@nixpkgs.nixlore.dev>
References: <10082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10082#issuecomment-144426778
X-GitHub-Login: a1russell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, unfortunately I didn't. That must have happened as I was working on this. I did try to ask around on IRC a few times, and @roconnor said it would be fine for me to work on this, but I never caught you @the-kenny.

I haven't had a chance to try that new package yet, but from reading it seems that it would require two steps: run `dfhack_install_dir` and _then_ run `dfhack`.

My approach I am hoping is cleaner than that. If I'm wrong about how to run dfhack from #9972 then problem solved for me.
