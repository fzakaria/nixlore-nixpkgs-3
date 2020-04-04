From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust-cbindgen: 0.13.1 -> 0.13.2
Date: Sat, 04 Apr 2020 13:22:38 +0000
Message-ID: <83247.c609027735@nixpkgs.nixlore.dev>
In-Reply-To: <83247@nixpkgs.nixlore.dev>
References: <83247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83247#issuecomment-609027735
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In doing some further experimentation, I found that, even when
constrained to a single core, the rustc proccess for the gkrust crate
(which is where I've noticed Firefox usually fails) peaks at 6.5G
resident.

6.5G!  For a single compiler invocation!
