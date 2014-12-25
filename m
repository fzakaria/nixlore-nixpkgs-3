From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sudo: preserve $MODULE_DIR
Date: Thu, 25 Dec 2014 14:46:44 +0000
Message-ID: <5466.c68105152@nixpkgs.nixlore.dev>
In-Reply-To: <5466@nixpkgs.nixlore.dev>
References: <5466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5466#issuecomment-68105152
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Easy to test for, no? Just check for an appropriate file in
/run/current-system?

On Thu, Dec 25, 2014, 2:28 PM Bjørn Forsman notifications@github.com
wrote:

> @wmertens https://github.com/wmertens: That was my first thought, but
> then I realized that this would break on non-NixOS systems.
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/pull/5466#issuecomment-68103357.
