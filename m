From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: alacritty: broken darwin build
Date: Tue, 06 Nov 2018 14:55:14 +0000
Message-ID: <49693.c436280729@nixpkgs.nixlore.dev>
In-Reply-To: <49693@nixpkgs.nixlore.dev>
References: <49693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49693#issuecomment-436280729
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another interesting data point. Both in the trace above and in some work project that I tried, the linking error seems to occur in doc tests.

Maybe a temporary work around is not running doc tests for Rust derivations? (`cargo test --lib`)
