From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Generalize notion of arch-dependent modules
Date: Fri, 23 Jun 2017 11:22:11 +0000
Message-ID: <26287.c310641012@nixpkgs.nixlore.dev>
In-Reply-To: <26287@nixpkgs.nixlore.dev>
References: <26287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26287#issuecomment-310641012
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, that seems similar.  I can't immediately see into further consequences of either approach, it was mainly intuition to do it the other way.  Zipping the top-level set hopefully won't make a noticeable slow-down (it's memoized).
