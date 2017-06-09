From: "clhodapp" <clhodapp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: chromium.enableWideVine does not build
Date: Fri, 09 Jun 2017 05:07:47 +0000
Message-ID: <26299.c307296538@nixpkgs.nixlore.dev>
In-Reply-To: <26299@nixpkgs.nixlore.dev>
References: <26299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26299#issuecomment-307296538
X-GitHub-Login: clhodapp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This looks just like the error I got when I tried locally to get Chromium building under a stdenv with the patchelf from the head of master (with the fixes @edolstra references in #22333). I guess upstream Chrome are publishing valid Widevine ELFs again, but the dependency set has changed (grown). And yeah, it's shocking how long Chromium takes to build. I wonder if #22333 should be closed in favor of this issue...
