From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gen-oath-safe: add dependency on file command
Date: Sat, 11 Jul 2020 08:23:00 +0000
Message-ID: <88629.c657014448@nixpkgs.nixlore.dev>
In-Reply-To: <88629@nixpkgs.nixlore.dev>
References: <88629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88629#issuecomment-657014448
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You have a little typo, the status is called `needs_merger` (and you need to set to `needs_reviewer` first anyway).

Diff looks good to me. Would be nice if the tool had a little sanity-check test script, but at least this fixes it for now. ofBorg failure is indeed weird, lets see if we can fix it by turning it off and on again.

@GrahamcOfBorg eval
@GrahamcOfBorg build gen-oath-safe
