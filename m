From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] darwin.libsecurity: fix for gnustep makefiles
Date: Tue, 23 Aug 2016 19:23:52 +0000
Message-ID: <17864.c241847507@nixpkgs.nixlore.dev>
In-Reply-To: <17864@nixpkgs.nixlore.dev>
References: <17864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17864#issuecomment-241847507
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

gnustep-make should still be available but probably best to keep stuff consistent. I think the GNUSTEP_MAKEFILES part is all that is really necessary.
