From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: 18.2.2 -> 18.2.3
Date: Mon, 22 Oct 2018 20:32:47 +0000
Message-ID: <48733.c431973629@nixpkgs.nixlore.dev>
In-Reply-To: <48733@nixpkgs.nixlore.dev>
References: <48733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48733#issuecomment-431973629
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat Yeah, agreed.  Even an 8-bit collision on successive releases is unlikely, but it's just likely enough that I don't want anyone to ever have to find that problem the hard way. :)

@dtzWill 

I pushed a fixup in case you want to squash it into your PR: https://github.com/corngood/nixpkgs/commit/fda9b5fdb42d961c468683aa2e0842a0c59be438

The patch applies cleanly, so I don't expect any problems.  I'm just building it locally now.
