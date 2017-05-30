From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Janestreet 0.9
Date: Tue, 30 May 2017 06:28:42 +0000
Message-ID: <25658.c304786376@nixpkgs.nixlore.dev>
In-Reply-To: <25658@nixpkgs.nixlore.dev>
References: <25658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25658#issuecomment-304786376
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding `gcc` to `re2`’s `buildInputs` make the build go through. But this looks like a bad idea.

Moreover, it results in crazy linking errors in `patdiff` build.

I think it’s worth telling upstream about this issue.

About `patdiff` again: does the build inputs need to be propagated?
