From: "edwtjo" <edwtjo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ati-drivers: package update
Date: Tue, 10 May 2016 11:48:38 +0000
Message-ID: <15207.c218134558@nixpkgs.nixlore.dev>
In-Reply-To: <15207@nixpkgs.nixlore.dev>
References: <15207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15207#issuecomment-218134558
X-GitHub-Login: edwtjo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems we still need `extraDRIlibs`, I at least got most applications going by this small change. It still isn't good since GLX doesn't seem supported on my card anymore, I'll try to do some more digging.
