From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Changes needed by Reflex Platform
Date: Mon, 27 Feb 2017 21:34:50 +0000
Message-ID: <23199.c282861490@nixpkgs.nixlore.dev>
In-Reply-To: <23199@nixpkgs.nixlore.dev>
References: <23199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23199#issuecomment-282861490
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @cstrahan Wow, you've gone above and beyond! So much better!

:)

> I'm confused how the patch applies, since the line numbers are certainly different. :/

From [the docs](https://www.gnu.org/software/diffutils/manual/html_node/Inexact.html):

> For context diffs, and to a lesser extent normal diffs, `patch` can detect when the line numbers mentioned in the patch are incorrect, and it attempts to find the correct place to apply each hunk of the patch. As a first guess, it takes the line number mentioned in the hunk, plus or minus any offset used in applying the previous hunk. If that is not the correct place, `patch` scans both forward and backward for a set of lines matching the context given in the hunk.

I'll give this one last sanity check tonight, check for anything I can simplify, and then merge to master.
