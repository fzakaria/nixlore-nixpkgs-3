From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] preview: add Shenandoah GC to openjdk packages by default
Date: Sat, 13 Apr 2019 21:39:35 +0000
Message-ID: <37722.c482892228@nixpkgs.nixlore.dev>
In-Reply-To: <37722@nixpkgs.nixlore.dev>
References: <37722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37722#issuecomment-482892228
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A package option would be the least intrusive way to introduce this feature. Mainly because seems not clear what other effects Shenandoah has when `-XX:+UseShenandoahGC`. Having a package option makes it very explicit whether Shenandoah is used in nixpkgs.
