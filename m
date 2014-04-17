From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Simplify kernel build
Date: Thu, 17 Apr 2014 13:35:18 +0000
Message-ID: <2296.c40714231@nixpkgs.nixlore.dev>
In-Reply-To: <2296@nixpkgs.nixlore.dev>
References: <2296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2296#issuecomment-40714231
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, it used to be checked, if it's not now that's a bug somewhere. The minimal kernel tests are designed specifically to validate that: They build a kernel with all N except for things required by the modules included in the test.
