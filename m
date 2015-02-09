From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kill libiconvOr*
Date: Mon, 09 Feb 2015 16:36:05 +0000
Message-ID: <6166.c73540677@nixpkgs.nixlore.dev>
In-Reply-To: <6166@nixpkgs.nixlore.dev>
References: <6166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6166#issuecomment-73540677
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We have this ability to do really flexible things with nix, and instead we keep to a model that has proven to slow things down considerably. Show me that the staging process has actually been streamlined, or that it provides a benefit that can't be achieved by just setting a packageOverride, or that I'm really going agains the entire will of the community here, and I'll back off. But frankly this seems like a case where we're slowing down improvements so that people can stick to outdated workflows.
