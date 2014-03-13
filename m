From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Investigate system(3) without /bin/sh
Date: Thu, 13 Mar 2014 19:45:17 +0000
Message-ID: <1434.c37578023@nixpkgs.nixlore.dev>
In-Reply-To: <1434@nixpkgs.nixlore.dev>
References: <1434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1434#issuecomment-37578023
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I **am** in favor of hard-coding the path. For the final glibc I see no better way. I even have some WIP on it, but that's been stalled for a week, as I see that much simpler and less controversial changes have "problems" getting into master (#1840).
