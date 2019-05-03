From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libvpx: 1.7.0 -> 1.8.1
Date: Fri, 03 May 2019 11:43:45 +0000
Message-ID: <60826.c489068445@nixpkgs.nixlore.dev>
In-Reply-To: <60826@nixpkgs.nixlore.dev>
References: <60826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60826#issuecomment-489068445
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Firefox-based projects* will need some attention: https://bugzilla.mozilla.org/show_bug.cgi?id=1525393

I think simplest solution for this would be to (temporarily?) let them use the vendored versions, removing it as a dependency and dropping `--with-system-libvpx`.

Would be nice to upgrade it there as well, though...
