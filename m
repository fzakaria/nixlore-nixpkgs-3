From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: grsecurity: Out-of-box experience
Date: Tue, 10 May 2016 14:27:55 +0000
Message-ID: <15293.c218174537@nixpkgs.nixlore.dev>
In-Reply-To: <15293@nixpkgs.nixlore.dev>
References: <15293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15293#issuecomment-218174537
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've pushed a stop-gap change that ought to address the main part of the issue here.

I think the resource overstep message is related to auditing; my guess is that grsec isn't blocking anything here but simply reporting on it.
