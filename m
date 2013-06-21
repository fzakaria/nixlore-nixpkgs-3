From: "craff" <craff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] weston now compiles ! but I could not run it
Date: Fri, 21 Jun 2013 21:45:02 +0000
Message-ID: <649.c19842610@nixpkgs.nixlore.dev>
In-Reply-To: <649@nixpkgs.nixlore.dev>
References: <649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/649#issuecomment-19842610
X-GitHub-Login: craff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 This is done, on this branch : mesa is all in one dir and the is a lowPrio mesa_full with enough library for weston. Normally, if only weston requires mesa_full, nobody should install mesa_full as a dependency.

If really if you think this is bad:
- explain me with more detail why ... keep in mind that I am new to nix.
- do a patch on this branchthat allow the compilation of weston.
