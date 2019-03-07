From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [18.09] X-Server fails to start since latest update
Date: Thu, 07 Mar 2019 07:16:19 +0000
Message-ID: <56904.c470413863@nixpkgs.nixlore.dev>
In-Reply-To: <56904@nixpkgs.nixlore.dev>
References: <56904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56904#issuecomment-470413863
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at diff between the two commits, kernel seems the most likely.  Without some concrete info like logs, it seems hard to report anywhere, so I would most likely try to find the particular commit causing this.  Bisection should work in the worst case.  One may be able to tip-off the candidate by looking at commit log, but I probably can't do that confidently, and log2 grows so slowly...
