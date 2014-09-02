From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Small changes to the logic how stdenvLinux handles the gcc wrapper
Date: Tue, 02 Sep 2014 06:56:36 +0000
Message-ID: <3833.c54115534@nixpkgs.nixlore.dev>
In-Reply-To: <3833@nixpkgs.nixlore.dev>
References: <3833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3833#issuecomment-54115534
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems to be a nice cleanup.

Seems not to change the functionality/quality resulting stdenv, am I right?

Switch to single-threaded Perl is to have more freedom with libc choice in the intermediate stages, right?

If both answers are positive, maybe it is even OK to merge into staging right now.

@edolstra what is the current policy for merging apparently-safe changes into staging? [Also, is the plan for merging staging into master — wait for ZHF to clean Linux completely and then check what is broken?]
