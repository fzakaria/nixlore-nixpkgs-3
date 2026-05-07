From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lute: init at 1.0.0
Date: Thu, 07 May 2026 05:57:01 +0000
Message-ID: <511134.c4394458098@nixpkgs.nixlore.dev>
In-Reply-To: <511134@nixpkgs.nixlore.dev>
References: <511134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511134#issuecomment-4394458098
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260507055701.dnJGPR0FHtb_JwcAELqdXHZRvbiNMiAln_3jn6EjjO0@z>

> we cannot vendor all those libraries

Hm this is difficult then because the upstream build system currently builds all dependencies directly and links against them statically with no support for linking against system libraries. I'll have to patch it quite a bit in this case.

I'll try it out and see if I can get it into upstream later on.
