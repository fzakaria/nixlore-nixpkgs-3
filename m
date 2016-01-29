From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] NAnt
Date: Fri, 29 Jan 2016 22:05:53 +0000
Message-ID: <12682.c176990589@nixpkgs.nixlore.dev>
In-Reply-To: <12682@nixpkgs.nixlore.dev>
References: <12682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12682#issuecomment-176990589
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Second guess: you specify `mono-2.0` as `nant` target in `buildPhase`. Why not `mono-4.5`?
