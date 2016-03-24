From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper: add option to skip flags for native optimizations
Date: Thu, 24 Mar 2016 18:08:00 +0000
Message-ID: <13941.c200953306@nixpkgs.nixlore.dev>
In-Reply-To: <13941@nixpkgs.nixlore.dev>
References: <13941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13941#issuecomment-200953306
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, this depends on whether we (almost) always want to report those as upstream bugs. If we don't then I don't see much reason to explicitly fix this each time. So -- do we (I don't have a strong opinion on this)?

EDIT: Another option may be to emit warnings so that we know that flags are omitted.
