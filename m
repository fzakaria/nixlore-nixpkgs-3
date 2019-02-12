From: "dywedir" <dywedir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oxipng: 2.1.8 -> 2.2.0
Date: Tue, 12 Feb 2019 11:03:17 +0000
Message-ID: <55072.c462716456@nixpkgs.nixlore.dev>
In-Reply-To: <55072@nixpkgs.nixlore.dev>
References: <55072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55072#issuecomment-462716456
X-GitHub-Login: dywedir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If arm-always feature is set (build with --features=arm-always), ARM will be supported on Rust stable, but without a runtime check (i.e. it will crash if run on an unsupported ARM CPU).

IMHO, it's better than disabling the build on ARM.
