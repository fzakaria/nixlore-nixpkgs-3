From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add uim: A multilingual input method framework.
Date: Fri, 25 Jul 2014 16:04:33 +0000
Message-ID: <2450.c50169651@nixpkgs.nixlore.dev>
In-Reply-To: <2450@nixpkgs.nixlore.dev>
References: <2450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2450#issuecomment-50169651
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@taku0 Non-wrapped gtk apps are not displaying icons properly.
I plan to make a wrapper for glibish stuff. It's just that I'd like to see all patterns first. However, making the change in gtk also makes sense. If one wants to change the modules, one can always wrap the binary. Same goes for gdkpixbuf.
I'm kind of in doubt now. Maybe changing gtk makes sense. After all, if gdkpixbuf changes, gtk changes too already. About IM modules not, but still all gtk apps will have to be recompiled.
