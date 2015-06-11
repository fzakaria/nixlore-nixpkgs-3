From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Samba: fix missing dependencies for building sambaFull
Date: Thu, 11 Jun 2015 09:59:46 +0000
Message-ID: <8269.c111073050@nixpkgs.nixlore.dev>
In-Reply-To: <8269@nixpkgs.nixlore.dev>
References: <8269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8269#issuecomment-111073050
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What are those dependencies needed for? AFAIK, stuff like `subunit` and `nss_wrapper` is only used by the test suite that we don't run.
