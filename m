From: "snicket2100" <snicket2100@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firejail: local profile handling fixed
Date: Sat, 28 Mar 2020 10:33:06 +0000
Message-ID: <83515.c605428486@nixpkgs.nixlore.dev>
In-Reply-To: <83515@nixpkgs.nixlore.dev>
References: <83515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83515#issuecomment-605428486
X-GitHub-Login: snicket2100
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So it does with `/etc/firejail`.

I am not claiming I am perfectly happy with this solution, but I couldn't come up with anything more elegant that would cover both cases, without patching `firejail` itself.
