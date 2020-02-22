From: "nmattia" <nmattia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] niv: reduce the closure size when using the executable
Date: Sat, 22 Feb 2020 15:05:34 +0000
Message-ID: <80644.c589964496@nixpkgs.nixlore.dev>
In-Reply-To: <80644@nixpkgs.nixlore.dev>
References: <80644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80644#issuecomment-589964496
X-GitHub-Login: nmattia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue brought up by @doronbehar is definitely upstream, I'll have to fix it there.

Re. this particular issue, I can't reproduce. I think we can close when @knl confirms https://github.com/NixOS/nixpkgs/pull/80644#issuecomment-589627782
