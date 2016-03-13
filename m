From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Missing symbol for glxinfo
Date: Sun, 13 Mar 2016 14:47:08 +0000
Message-ID: <6364.c195967217@nixpkgs.nixlore.dev>
In-Reply-To: <6364@nixpkgs.nixlore.dev>
References: <6364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6364#issuecomment-195967217
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(triage) @berdario I am closing this issue as it is over a year old and likely fixed by updates in the mean time.

If it is still not fixed, it looks like the fix involves not loading different glibc versions in the same binary, which will need further investigation into what is linked where.
