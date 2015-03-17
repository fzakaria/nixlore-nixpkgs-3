From: "robinbb" <robinbb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add Perl module App::Sqitch
Date: Tue, 17 Mar 2015 11:59:56 +0000
Message-ID: <6810.c82305863@nixpkgs.nixlore.dev>
In-Reply-To: <6810@nixpkgs.nixlore.dev>
References: <6810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6810#issuecomment-82305863
X-GitHub-Login: robinbb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lethalman It could be, but it might be better to treat them separately. This one merely adds the App::Sqitch module as a Perl module, for those who might want to use it as-is. Then, #6817 adds the Sqitch app proper, and has more to overcome in the way of peer review. I'm hoping that they will be treated separately.
