From: "Moredread" <Moredread@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] calibre: Fix error when sending E-Mails
Date: Wed, 22 Nov 2017 19:11:13 +0000
Message-ID: <31936.c346446758@nixpkgs.nixlore.dev>
In-Reply-To: <31936@nixpkgs.nixlore.dev>
References: <31936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31936#issuecomment-346446758
X-GitHub-Login: Moredread
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would you consider cherry-picking the commit on the release-17.09 branch, please? I've tested it there, and it works fine.

Because the patch only adds a dependency and fixes a serious issue, disabling a rather large feature, I think it well suitated for a backport
