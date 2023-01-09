From: "solna86" <solna86@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Have git ask password in the terminal as the default option.
Date: Mon, 09 Jan 2023 00:45:24 +0000
Message-ID: <24311.c1374980915@nixpkgs.nixlore.dev>
In-Reply-To: <24311@nixpkgs.nixlore.dev>
References: <24311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24311#issuecomment-1374980915
X-GitHub-Login: solna86
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * Git is misusing `SSH_ASKPASS`, which is the root of our problem.

If this is true @DerickEddington, perhaps we should simply report this upstream to Git?

>  * Not having to mess with `SSH_ASKPASS` would be better for making Git ask on the terminal

I agree, setting this to an empty string is ugly. Also if not set to an empty string, it freezes some WMs.
