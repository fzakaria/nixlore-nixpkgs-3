From: "CrazedProgrammer" <CrazedProgrammer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] i3blocks: 1.4 -> unstable-2019-02-07
Date: Sun, 07 Apr 2019 10:30:56 +0000
Message-ID: <59099.c480578056@nixpkgs.nixlore.dev>
In-Reply-To: <59099@nixpkgs.nixlore.dev>
References: <59099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59099#issuecomment-480578056
X-GitHub-Login: CrazedProgrammer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The standard way to do it would be `version = "unstable-YYYY-MM-DD";`, and the commit message `i3blocks: 1.4 -> unstable-YYYY-MM-DD`, with the date referring to the date that the commit was made.

I'm not sure if it's valuable to keep the 1.4 version in nixpkgs. Now that I see it, the package also lacks a maintainer.
