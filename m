From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [18.09] Apache httpd: 2.4.34 -> 2.4.38
Date: Tue, 26 Feb 2019 00:02:21 +0000
Message-ID: <56374.c467235179@nixpkgs.nixlore.dev>
In-Reply-To: <56374@nixpkgs.nixlore.dev>
References: <56374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56374#issuecomment-467235179
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tokudan I wouldn't call this irrelevant. In https://github.com/NixOS/nixpkgs/pull/55925 I asked @peti if there was a specific reason apache hasn't been bumped in 18.09 yet... though haven't received a response yet.

The apache version in 18.09 very well may have a CVE (or two) that applies to us, see https://www-us.apache.org/dist/httpd/CHANGES_2.4

Consider reopening this PR. I would have opened it myself but was waiting on an answer as I mentioned.
