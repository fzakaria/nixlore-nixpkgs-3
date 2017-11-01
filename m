From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CODEOWNERS: fix path notation
Date: Wed, 01 Nov 2017 18:36:44 +0000
Message-ID: <31101.c341199123@nixpkgs.nixlore.dev>
In-Reply-To: <31101@nixpkgs.nixlore.dev>
References: <31101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31101#issuecomment-341199123
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@zimbatm if you could, there’s also an error in Darwin maintainers. It should be ```@NixOS/darwin-maintainers``` not what’s there now.

Also are trailing slashes relevant at all in CODEOWNERS? I suspect not but might impact traversal somehow.
