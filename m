From: "philandstuff" <philandstuff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix bazel package
Date: Tue, 28 Jul 2015 11:17:04 +0000
Message-ID: <9008.c125563246@nixpkgs.nixlore.dev>
In-Reply-To: <9008@nixpkgs.nixlore.dev>
References: <9008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9008#issuecomment-125563246
X-GitHub-Login: philandstuff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does it not depend on the jdk being available in the path? What happens if I build bazel and try and run it without implicitly having the jdk available?

Good point.  I'll re-add the wrapProgram using ${jdk.home} as well then.
