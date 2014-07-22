From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix icu4c build on darwin
Date: Tue, 22 Jul 2014 10:27:35 +0000
Message-ID: <3318.c49721996@nixpkgs.nixlore.dev>
In-Reply-To: <3318@nixpkgs.nixlore.dev>
References: <3318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3318#issuecomment-49721996
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would it hurt to give the `--enable-rpath` option on all platforms, i.e. not just on Darwin?
