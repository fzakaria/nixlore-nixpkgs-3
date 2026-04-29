From: "musjj" <musjj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Plymouth does not show password prompt with encrypted root
Date: Wed, 29 Apr 2026 16:42:34 +0000
Message-ID: <26722.c4345696593@nixpkgs.nixlore.dev>
In-Reply-To: <26722@nixpkgs.nixlore.dev>
References: <26722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26722#issuecomment-4345696593
X-GitHub-Login: musjj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm also occasionally experiencing this even with `boot.initrd.systemd` enabled. Like mentioned above, it looks like that there's some kind of race condition. 

Sometimes the Plymouth password prompt is displayed just fine, sometimes it doesn't.

Does anyone know any workarounds?
