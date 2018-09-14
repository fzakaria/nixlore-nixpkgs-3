From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 18.09 Zero Hydra Failures
Date: Fri, 14 Sep 2018 02:36:25 +0000
Message-ID: <45960.c421212253@nixpkgs.nixlore.dev>
In-Reply-To: <45960@nixpkgs.nixlore.dev>
References: <45960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45960#issuecomment-421212253
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi! Reporting time. It has been pointed out to me that dependency failure resolutions will show false positives (things that ended up not failing). I'm working on fixing it, but there is still value in the data, even though some of them are not broken. If you're using the "Problematic dependencies" section in this report, do verify first whether it *is* or not problematic :).

 * https://gist.github.com/samueldr/7b963f3afdbf804b70e8f4aca2a4e34a

Here's the script: [`eval-report`](https://github.com/samueldr/nix-review-tools/blob/master/eval-report), cc @danbst @Mic92 who asked previously.
