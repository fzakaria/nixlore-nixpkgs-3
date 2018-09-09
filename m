From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] Move to libglvnd for OpenGL
Date: Sun, 09 Sep 2018 23:02:50 +0000
Message-ID: <37369.c419751554@nixpkgs.nixlore.dev>
In-Reply-To: <37369@nixpkgs.nixlore.dev>
References: <37369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37369#issuecomment-419751554
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This broke glfw and/or libepoxy, whichever one tries to find libGL.so.1. It also broke zsnes.

Can you give examples in "I run this, I get this error" format so I could try to reproduce those?

> https://github.com/anholt/libepoxy/blob/master/src/dispatch_common.c#L192

Can they just run pkg-config or something? Hardcoding library names with their versions looks rather strange to me.
