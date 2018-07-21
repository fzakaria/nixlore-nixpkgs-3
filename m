From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [WIP] Deprecate packageOverrides
Date: Sat, 21 Jul 2018 23:10:55 +0000
Message-ID: <43560.c406829184@nixpkgs.nixlore.dev>
In-Reply-To: <43560@nixpkgs.nixlore.dev>
References: <43560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43560#issuecomment-406829184
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra  :
> Unless supporting packageOverrides imposes severe hardship on us, we should not remove it. We shouldn't get in the habit of unnecessarily breaking people's configurations.

Simplifying the problem we are working with while moving towards something which has more feature with a simpler model sounds like a good goal.

Deprecating a feature for X versions before removing it is a good way to know what are the problems, and improve the documentation to migrate from the old scheme to the new one.

If we do not allow to change existing features, then we are left with only adding complexity. This can only result in tools which are harder to understand and to use properly.
