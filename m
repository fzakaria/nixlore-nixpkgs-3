From: "elitak" <elitak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] glibc, gcc: closure-size fixes for ARM targets
Date: Tue, 31 May 2016 19:36:48 +0000
Message-ID: <15867.c222796455@nixpkgs.nixlore.dev>
In-Reply-To: <15867@nixpkgs.nixlore.dev>
References: <15867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15867#issuecomment-222796455
X-GitHub-Login: elitak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, sorry, I will recapitulate before it's merged, reorganizing the fixes to different gcc versions into parallel rather than serial commits. Since this includes changes to the core of nixpkgs, I wanted to leave lots of time for review.

I would like approval especially of removing glibc's builder.sh; it may have consequences I haven't been able to imagine.
