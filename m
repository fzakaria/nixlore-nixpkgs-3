From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rubygems with native extensions reference /bin/sh directly
Date: Tue, 12 Nov 2019 22:11:54 +0000
Message-ID: <73310.c553140594@nixpkgs.nixlore.dev>
In-Reply-To: <73310@nixpkgs.nixlore.dev>
References: <73310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73310#issuecomment-553140594
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We do in fact allow `/bin/sh` in the profile, interesting. So this is specifically a macOS 10.15 issue.
