From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] proj: 5.2.0 -> 6.1.1
Date: Sun, 14 Jul 2019 07:50:26 +0000
Message-ID: <64551.r261569917@nixpkgs.nixlore.dev>
In-Reply-To: <64551@nixpkgs.nixlore.dev>
References: <64551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64551#pullrequestreview-261569917
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you, this looks good! Just a minor comment about the attribute names. Let's stick to only the major versions, as we don't have multiple minor versions and would never pin on patch version either.

> Turned into way more of pain that I originally thought it would be.

That's often how it is, especially as you go a bit lower in the stack. The geo packages are especially notorious.
