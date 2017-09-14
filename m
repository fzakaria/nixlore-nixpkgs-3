From: "disassembler" <disassembler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] locustio: 0.7.2 -> 0.7.5
Date: Thu, 14 Sep 2017 06:23:46 +0000
Message-ID: <29345.c329385500@nixpkgs.nixlore.dev>
In-Reply-To: <29345@nixpkgs.nixlore.dev>
References: <29345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29345#issuecomment-329385500
X-GitHub-Login: disassembler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried upgrading gevent to 1.2.2 as default version and that just brought in a mess with nox review (lots of stuff already broken), so I added 1.2.2 instead of upgrading for now. This builds and all dependencies do as well.
