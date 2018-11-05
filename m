From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] release-lib: Fix `pkgsFor`
Date: Mon, 05 Nov 2018 18:15:03 +0000
Message-ID: <49795.c435977615@nixpkgs.nixlore.dev>
In-Reply-To: <49795@nixpkgs.nixlore.dev>
References: <49795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49795#issuecomment-435977615
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually on second thought this is at least as good, as `pkgsForCross null "my-system"` should work in any event, so if this fails the failure is on another line. I'll merge this after ofborg; let me know if you need any other fixes.
