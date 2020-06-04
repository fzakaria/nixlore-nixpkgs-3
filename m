From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] [WIP] sage: 8.9 -> 9.0, switch to python3
Date: Thu, 04 Jun 2020 20:57:48 +0000
Message-ID: <70474.c639112516@nixpkgs.nixlore.dev>
In-Reply-To: <70474@nixpkgs.nixlore.dev>
References: <70474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70474#issuecomment-639112516
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, and we probably don't have to wait that long either. The development branch dropped python2 support just recently. I expect the upstream effort to add compatibility with newer python libraries to pick up steam now. Once that happens, we can hopefully backport those changes to the current stable sage version.
