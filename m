From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python27Packages.picos: 1.2.0 -> 2.0
Date: Tue, 31 Mar 2020 17:29:09 +0000
Message-ID: <81971.c606766955@nixpkgs.nixlore.dev>
In-Reply-To: <81971@nixpkgs.nixlore.dev>
References: <81971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81971#issuecomment-606766955
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After a small investigation, it appears that we need also the `networkx` dependency to run the tests. I just tried and now it works, I'll push my new updates.
