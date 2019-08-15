From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustPackages.clippy: init at rust-1.36.0
Date: Thu, 15 Aug 2019 15:49:20 +0000
Message-ID: <66681.c521690958@nixpkgs.nixlore.dev>
In-Reply-To: <66681@nixpkgs.nixlore.dev>
References: <66681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66681#issuecomment-521690958
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I fixed the `@rpath/librustc_driver-ec53b32ba44677b6.dylib` issue by depending on `rustc`.
