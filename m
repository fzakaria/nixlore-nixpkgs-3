From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] perl-LWP: enable tests + a few version bumps
Date: Thu, 30 Jul 2015 23:16:50 +0000
Message-ID: <8929.c126517631@nixpkgs.nixlore.dev>
In-Reply-To: <8929@nixpkgs.nixlore.dev>
References: <8929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8929#issuecomment-126517631
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, looks like a bunch of packages have been made dependent on cacert (e.g. in cd52c044568bdf1108428698048a9af92dc0b625), which is a bad idea.
