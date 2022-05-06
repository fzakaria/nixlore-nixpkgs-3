From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wrapPython breaks python programs that uses parantheses around future imports
Date: Fri, 06 May 2022 05:41:33 +0000
Message-ID: <40427.c1119277308@nixpkgs.nixlore.dev>
In-Reply-To: <40427@nixpkgs.nixlore.dev>
References: <40427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40427#issuecomment-1119277308
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

use an actual python parser (not a sed regex) to parse & patch the concrete syntax tree?
downside of [libcst](https://github.com/Instagram/LibCST): python dependency in "nix core tools"
