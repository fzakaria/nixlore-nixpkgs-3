From: "mrobbetts" <mrobbetts@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to build kernel-4.7.7
Date: Fri, 21 Oct 2016 19:41:34 +0000
Message-ID: <19698.c255448806@nixpkgs.nixlore.dev>
In-Reply-To: <19698@nixpkgs.nixlore.dev>
References: <19698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19698#issuecomment-255448806
X-GitHub-Login: mrobbetts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@joachifm, thanks for looking into this! If it helps, the command you gave me completes just fine.

Well done finding the offending commit. I'm curious though: since that commit landed in April, do you know why it has only broken things now? I've been using grsecurity on my nixos machine for a few months with no problems.
