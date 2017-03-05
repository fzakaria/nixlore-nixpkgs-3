From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: patchelf fails in chromium 56 build with widevine plugin
Date: Sun, 05 Mar 2017 21:52:16 +0000
Message-ID: <22333.c284265973@nixpkgs.nixlore.dev>
In-Reply-To: <22333@nixpkgs.nixlore.dev>
References: <22333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22333#issuecomment-284265973
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> However, I've removed the assertion from patchelf since patchelf doesn't really care whether DT_STRTAB is correct.

Nice! However, the issue still affects nixpkgs users :-/ Any plans to make a complete fix for us? (I.e. make patchelf release and update nixpkgs.)

Or do you need testers? I just set up a private Hydra, I guess I can try rebuilding the world with newest patchelf, if that helps.
