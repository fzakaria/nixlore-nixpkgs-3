From: "florianjacob" <florianjacob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] piwik & piwik service: init at 3.0.4
Date: Sat, 17 Jun 2017 21:12:34 +0000
Message-ID: <26073.c309240488@nixpkgs.nixlore.dev>
In-Reply-To: <26073@nixpkgs.nixlore.dev>
References: <26073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26073#issuecomment-309240488
X-GitHub-Login: florianjacob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@joachifm / @alphor  I've aded a NixOS manual chapter for piwik now, and I think it's good not to try to cram it all into the description. 😄 If you don't have any other suggestions for the manual, I'd be ready to integrate now.

The manual also contains a paragraph on this sendmail issue, I'd remove it later if the issue is resolved, but it seems to be nothing trivial: https://github.com/NixOS/nixpkgs/issues/26611

@alphor can I get back on your offer to test other stuff? In case you have some kind of `sendmail` via nullmailer, postfix or something else, could you hit the „forgot password“ on piwik's login and try to reset it? This should result in an error displayed in the browser, and a journald log error like I posted it in the issue.
