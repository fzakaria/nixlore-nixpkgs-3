From: "jgillich" <jgillich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package Vulnerability Scanner
Date: Mon, 04 Jan 2016 22:25:53 +0000
Message-ID: <12035.c168830403@nixpkgs.nixlore.dev>
In-Reply-To: <12035@nixpkgs.nixlore.dev>
References: <12035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12035#issuecomment-168830403
X-GitHub-Login: jgillich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd like to go through the tree and remove stuff that has had obvious problems for a longer period of time. Can we need to establish some rules on how to handle abandoned software with vulnerabilities, like the XChat I mentioned? I think that we should remove such software if no new release with a fix for the vulnerability is made after some time, like 6 months.
