From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv: add isELFExec, isELFDyn, fix wrappers
Date: Fri, 16 Aug 2019 18:02:28 +0000
Message-ID: <66725.c522099304@nixpkgs.nixlore.dev>
In-Reply-To: <66725@nixpkgs.nixlore.dev>
References: <66725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66725#issuecomment-522099304
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  It would be good if we can get a fix for #65564 that avoids mass rebuilds, perhaps just inlining "isELFExec" in wrap-qt-apps-hook.sh would work?

I still think it will be a pretty large rebuild even if we do that.
