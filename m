From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix udisks service, since now /media is not created on activation
Date: Thu, 22 May 2014 10:12:31 +0000
Message-ID: <2716.c43870012@nixpkgs.nixlore.dev>
In-Reply-To: <2716@nixpkgs.nixlore.dev>
References: <2716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2716#issuecomment-43870012
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We don't actually need udisks1 anymore so I've deleted the module and the test.
