From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: slock: cannot disable the out-of-memory killer for this process
Date: Fri, 04 Sep 2015 12:27:12 +0000
Message-ID: <9656.c137722545@nixpkgs.nixlore.dev>
In-Reply-To: <9656@nixpkgs.nixlore.dev>
References: <9656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9656#issuecomment-137722545
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure whether I follow. Am I understanding you correctly that you feel the required setuid bit is too dangerous to be worth having just so that `slock` can disable OOM for its process? I.e. having setuid is more dangerous than the OOM killer was in the first place?
