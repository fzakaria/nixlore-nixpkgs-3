From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xapian: fix darwin build
Date: Fri, 22 Feb 2019 15:10:43 +0000
Message-ID: <55952.c466429469@nixpkgs.nixlore.dev>
In-Reply-To: <55952@nixpkgs.nixlore.dev>
References: <55952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55952#issuecomment-466429469
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Updated, but I'm not sure why that test fail on borg

Probably because the test is to strict on timings, and borg was doing a few things at once.
