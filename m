From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.strings: splitString, fix string comparison, use eqStrings instead
Date: Sat, 15 Mar 2014 23:14:47 +0000
Message-ID: <1774.c37741171@nixpkgs.nixlore.dev>
In-Reply-To: <1774@nixpkgs.nixlore.dev>
References: <1774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1774#issuecomment-37741171
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is just anoying from user perspective that this function does not work
if string has context associated. But it would be ok if we would have that
written in docs. I'm waiting for inline docs support and
markdown/restructured text, so i could document findings like that.
On Mar 15, 2014 6:18 PM, "Shea Levy" notifications@github.com wrote:

> Closed #1774 https://github.com/NixOS/nixpkgs/pull/1774.
> 
> ## 
> 
> Reply to this email directly or view it on GitHubhttps://github.com/NixOS/nixpkgs/pull/1774
> .
