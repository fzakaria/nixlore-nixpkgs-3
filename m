From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add note for necessary step of setting password
Date: Thu, 28 May 2020 10:03:00 +0000
Message-ID: <87863.c635245339@nixpkgs.nixlore.dev>
In-Reply-To: <87863@nixpkgs.nixlore.dev>
References: <87863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87863#issuecomment-635245339
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would rephrase the note to mention `mutableUsers = false`, and `users.users.passwordFile`, which is probably more frequent use-case than an unattended installation.

Also `sudo nixos-enter --command passwd` seems friendlier than chpasswd.
