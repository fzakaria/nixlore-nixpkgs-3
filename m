From: "mcmtroffaes" <mcmtroffaes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] windows improvements, mainly cross: linux -> mingw
Date: Tue, 26 Apr 2016 14:30:23 +0000
Message-ID: <14920.c214764206@nixpkgs.nixlore.dev>
In-Reply-To: <14920@nixpkgs.nixlore.dev>
References: <14920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14920#issuecomment-214764206
X-GitHub-Login: mcmtroffaes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The autotools patch isn't mingw specific; it originates from SUSE: http://ftp.suse.com/pub/people/sbrabec/bzip2/ and it just happens to fix most of the cross build issues too.

I assumed that the current bootstrap process depended on autotools already, I apologize if that's not the case and of course I agree that it is better to keep the bootstrap dependencies as minimal as possible.
