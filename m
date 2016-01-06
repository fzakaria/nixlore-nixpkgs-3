From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa_drivers: build with older LLVM 3.6
Date: Wed, 06 Jan 2016 17:48:39 +0000
Message-ID: <11367.c169401840@nixpkgs.nixlore.dev>
In-Reply-To: <11367@nixpkgs.nixlore.dev>
References: <11367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11367#issuecomment-169401840
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm currently running nouveau with llvm-3.7.0 and mesa-11.0.8, but I assume that wouldn't trigger the problem anyway. To find if something was fixed in the meantime, you may try these packageOverrides instead of those above

Well, the problem with nouveau must be different than the problem with radeon. The alternate overrides (which are the same as master?) do _not_ work with radeon.
