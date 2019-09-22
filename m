From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gscan2pdf: 2.5.5 -> 2.5.6
Date: Sun, 22 Sep 2019 12:09:54 +0000
Message-ID: <69036.c533876351@nixpkgs.nixlore.dev>
In-Reply-To: <69036@nixpkgs.nixlore.dev>
References: <69036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69036#issuecomment-533876351
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build of a transitive dependency (gcj) seems to fail on aarch64-linux on ofborg.
Should I disable this package (gscan2pdf) for this architecture?

This package otherwise builds and runs fine on x86_64_linux.
