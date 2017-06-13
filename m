From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Generalize notion of arch-dependent modules
Date: Tue, 13 Jun 2017 10:38:44 +0000
Message-ID: <26287.c308076887@nixpkgs.nixlore.dev>
In-Reply-To: <26287@nixpkgs.nixlore.dev>
References: <26287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26287#issuecomment-308076887
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat Yeah, I plan to do it this way after all (I had some doubts because while Nix is lazy we still need to compute at least the shallow top-level set one more time, and I don't know how long does it take).

I'll push a second revision in several days.
