From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libxml2: 2.9.3 -> 2.9.4 for three CVEs
Date: Wed, 25 May 2016 17:05:27 +0000
Message-ID: <15697.c221641036@nixpkgs.nixlore.dev>
In-Reply-To: <15697@nixpkgs.nixlore.dev>
References: <15697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15697#issuecomment-221641036
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, the test error persists even in latest XMLLibXML (2.0124). We might disable the tests, but I'd prefer to first make sure it's not some new bug in libxml.
