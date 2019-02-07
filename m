From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: LLVM package missing targets which are supposed to be enabled by default
Date: Thu, 07 Feb 2019 19:37:23 +0000
Message-ID: <55397.c461566912@nixpkgs.nixlore.dev>
In-Reply-To: <55397@nixpkgs.nixlore.dev>
References: <55397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55397#issuecomment-461566912
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nope! Conceivably a platform's bootstrap and base compiler (when clang or llvm-based) might eventually elide these but for anything using 'llvm' as a dependency (like zig) wouldn't be impacted, for he reasons you say. :).

And this isn't currently part of anyone's plans AFAIK anyway :). Glad it works now!
