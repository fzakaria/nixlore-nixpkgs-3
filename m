From: "nckx" <nckx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Update gup and rename gfxmonk -> timbertson
Date: Mon, 11 Apr 2016 16:01:15 +0000
Message-ID: <14600.c208423658@nixpkgs.nixlore.dev>
In-Reply-To: <14600@nixpkgs.nixlore.dev>
References: <14600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14600#issuecomment-208423658
X-GitHub-Login: nckx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks :)

I'd normally not bother with a PR for the bump, but @timbertson is also the gup upstream & might be using some kind of script/workflow that this would break.

If that's the case, I'd prefer to see less such generated code in nixpkgs. If not, there shouldn't be a reason to map releases to git hashes. We'll see...
