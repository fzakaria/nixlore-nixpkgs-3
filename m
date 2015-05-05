From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Documenting Nix attributes in source files
Date: Tue, 05 May 2015 10:48:01 +0000
Message-ID: <7692.c99030933@nixpkgs.nixlore.dev>
In-Reply-To: <7692@nixpkgs.nixlore.dev>
References: <7692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7692#issuecomment-99030933
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changed the title because that was not the primary idea: The source code comments are just **optional syntactic sugar**. Nice sugar imho.

The primary question is: Where can that data be stored (metataatributes?) so that it can be read at runtime. No two systems are going to have exactly the same nixexpressions, no two builds actually. Since it’s so dynamic I personally think it makes next to no sense having a tool statically generate documentation; people want to see the actual docs right from the current context.
