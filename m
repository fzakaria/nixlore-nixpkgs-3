From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cross glibc retains references to static gcc
Date: Wed, 21 Feb 2018 02:11:01 +0000
Message-ID: <35251.c367190271@nixpkgs.nixlore.dev>
In-Reply-To: <35251@nixpkgs.nixlore.dev>
References: <35251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35251#issuecomment-367190271
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ahhh. I bet this relates to how I had to nuke more refs in make-bootstrap-tools when I combined the native and cross versions.

I'm on my phone, so try `git log`ing that to see what I changed and then look there.
