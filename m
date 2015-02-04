From: "tel" <tel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: crypto++ does not build on OS X
Date: Wed, 04 Feb 2015 21:22:44 +0000
Message-ID: <6150.c72942185@nixpkgs.nixlore.dev>
In-Reply-To: <6150@nixpkgs.nixlore.dev>
References: <6150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6150#issuecomment-72942185
X-GitHub-Login: tel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems that removing `libtool` from `buildInputs` solves this issue. I'll drop that in a PR to continue the discussion.
