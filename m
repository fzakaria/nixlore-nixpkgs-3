From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: overrideDerivation doesn't work for setting separateDebugInfo
Date: Thu, 05 Nov 2015 16:55:39 +0000
Message-ID: <10721.c154121174@nixpkgs.nixlore.dev>
In-Reply-To: <10721@nixpkgs.nixlore.dev>
References: <10721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10721#issuecomment-154121174
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What's the runtime cost? In general, multiple layers of `.override` are bad for (memory) performance.
