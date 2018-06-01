From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pass-import: fix environment bugs
Date: Fri, 01 Jun 2018 18:38:43 +0000
Message-ID: <41371.c393972947@nixpkgs.nixlore.dev>
In-Reply-To: <41371@nixpkgs.nixlore.dev>
References: <41371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41371#issuecomment-393972947
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Haven't been able to build because of the many rebuilds triggered by #41369, but working on it.

You can test your changes with `--run "export PREFIX"` instead of `--export PREFIX`. I suspect that this will not help, but even if it does #41369 should not yet be merged because it does not seem useful for other packages.
