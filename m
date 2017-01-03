From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Use different license in documentation/manual
Date: Tue, 03 Jan 2017 23:25:24 +0000
Message-ID: <21623.c270254737@nixpkgs.nixlore.dev>
In-Reply-To: <21623@nixpkgs.nixlore.dev>
References: <21623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21623#issuecomment-270254737
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the printer probably does not understand licenses such as LGPL, but found a copyright tag, which it complains about. Stripping the metadata could solve the problem.

**Update** try to slice the pdf and skip the second page (which has the copyright remark). What kind of printer do you have? I hope you got it for free.
