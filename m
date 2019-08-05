From: "averelld" <averelld@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add x2goserver module
Date: Mon, 05 Aug 2019 16:37:33 +0000
Message-ID: <65283.c518307578@nixpkgs.nixlore.dev>
In-Reply-To: <65283@nixpkgs.nixlore.dev>
References: <65283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65283#issuecomment-518307578
X-GitHub-Login: averelld
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this is ready for another look, everything was updated except for the `/usr/local/bin/` linking code smell, which I still don't see a way around. Maybe we can add some warning to the enable-switch doc, but other than that I think it is gated behind the module flag as well as possible.

Changes are in 54d9243 and parent.
