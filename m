From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustc: enable codegen units and parallel building
Date: Thu, 22 Jun 2017 19:32:57 +0000
Message-ID: <21742.c310479864@nixpkgs.nixlore.dev>
In-Reply-To: <21742@nixpkgs.nixlore.dev>
References: <21742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21742#issuecomment-310479864
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@copumpkin: No, sorry. I simply filed an upstream Rust bug (rust-lang/rust#30181) when I ran into a build failure after setting `enableParallelBuilding=true`.

The upstream issue seems to have been marked closed with no indication that it was fixed. They asked if I could reproduce it with a current master commit but I currently don't have available time to do it.
