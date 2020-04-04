From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust-cbindgen: 0.13.1 -> 0.13.2
Date: Sat, 04 Apr 2020 13:37:22 +0000
Message-ID: <83247.c609029915@nixpkgs.nixlore.dev>
In-Reply-To: <83247@nixpkgs.nixlore.dev>
References: <83247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83247#issuecomment-609029915
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran the build on a AMD EPYC 7401P with 128GB, restricted to 1 core. `/tmp` is not on tmpfs. I can't really believe this is purely high memory usage.
