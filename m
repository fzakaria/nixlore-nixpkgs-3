From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell-taffybar-ghc7.8.3-0.3.0-shared broken with glib-0.13.0.1
Date: Sun, 09 Nov 2014 21:26:36 +0000
Message-ID: <3556.c62320505@nixpkgs.nixlore.dev>
In-Reply-To: <3556@nixpkgs.nixlore.dev>
References: <3556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3556#issuecomment-62320505
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@eduarrrd, I am sorry for closing the ticket without giving a more helpful response.

My problem was that it wasn't obvious to me what I'm supposed to do about the issue you've reported. Nixpkgs maintainers can -- in general -- not fix bugs in the software we distribute, i.e. I cannot rewrite taffybar to compile with some version of its build inputs. That is something the taffybar author must do -- or someone who's at least familiar with taffybar, which I am not. The fact that the issue had been open and unresponded to for a long time suggested to me that no other Nixpkgs maintainer felt up to the task of fixing this compiler error. So the ticket felt a bit out of place in the Nixpkgs issue tracker.

If you had framed your ticket differently, like, "please apply such and such patch to fix the build error" or "please revert to version x.y.z to fix the build error", then things would have been differently, I guess, but unfortunately the ticket just quoted some compiler error without any additional information about what this complaint means and what we, as Nixpkgs maintainers, are supposed to do about it.
