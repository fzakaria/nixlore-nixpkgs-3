From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Use openssl 1.1 by default
Date: Fri, 16 Feb 2018 10:29:18 +0000
Message-ID: <22357.c366198683@nixpkgs.nixlore.dev>
In-Reply-To: <22357@nixpkgs.nixlore.dev>
References: <22357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22357#issuecomment-366198683
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm certain that **if** it should get to 18.03, it needs to get to master soon (several days at most).

A similar thing holds for gcc-7, as we branch 18.03 in about two weeks, though there I'm confident much more is catchable during build-time.  With openssl the "dynamic" languages might give more trouble.
