From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs: refactor build
Date: Sat, 29 Oct 2016 19:53:20 +0000
Message-ID: <19973.c257112319@nixpkgs.nixlore.dev>
In-Reply-To: <19973@nixpkgs.nixlore.dev>
References: <19973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19973#issuecomment-257112319
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One more thing: In the initial comment you said that you are trying to make node.js smaller by basically removing the python/npm stuff. Can we make the buildInputs for the npm-only dependencies optional, dependent on whether npm is included or not?
