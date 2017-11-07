From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/xserver: fix X.org session script logging
Date: Tue, 07 Nov 2017 23:39:47 +0000
Message-ID: <29401.c342660903@nixpkgs.nixlore.dev>
In-Reply-To: <29401@nixpkgs.nixlore.dev>
References: <29401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29401#issuecomment-342660903
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, it took a little more effort than I initially expected.
I have tested every possible case and I'm confident the logging is now working as expected:
it's now possible to log to the journal, to .xsession-errors, to both, or none.

I have also renamed the options to be more consistent.
