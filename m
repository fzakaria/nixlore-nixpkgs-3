From: "Anton-Latukha" <Anton-Latukha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] services.emacs: fx: do not set EDITOR = [ ]
Date: Fri, 01 Nov 2019 00:21:44 +0000
Message-ID: <69318.c548619541@nixpkgs.nixlore.dev>
In-Reply-To: <69318@nixpkgs.nixlore.dev>
References: <69318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69318#issuecomment-548619541
X-GitHub-Login: Anton-Latukha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@worldofpeace 
Thanks, but you missed-out that I opened that bugreport, and it was about my Emacs service not working.

I figured-out why service was not working, so I closed that bug-report.

And it was really not about *this issue.

*this PR fixes what it fixes, and what we discuss here.

I've shown you above that that change of that form of `if` to `mkIf` that you did - misses the value of the variable. I've send to you the real proofs of official execution results on Nix language (by `nix-repl`) and also supported that with theoretical reasoning, showing that this fix I send is proper. And so far I got no response from you.

Can you assume that you can be wrong? For example as a person that already made a number of misses and errors in this thread. And as the most person writing code - you propagate these errors in mass in the code, that people need to experience later, troubleshoot and fix afterward, and you block them from that?
