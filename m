From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Glibc with shell
Date: Tue, 18 Nov 2014 10:01:18 +0000
Message-ID: <4998.c63446880@nixpkgs.nixlore.dev>
In-Reply-To: <4998@nixpkgs.nixlore.dev>
References: <4998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4998#issuecomment-63446880
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, I'm not really enthusiastic about this approach. Combining Glibc and bash into one package seems kind of ugly to me...

Also, what does "final Glibc" mean? We build Glibc only once.
