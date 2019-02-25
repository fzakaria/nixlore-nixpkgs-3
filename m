From: "jules2689" <jules2689@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Use C++ 11 for MySQL 5.7 to fix build in mac
Date: Mon, 25 Feb 2019 22:27:23 +0000
Message-ID: <56384.c467209555@nixpkgs.nixlore.dev>
In-Reply-To: <56384@nixpkgs.nixlore.dev>
References: <56384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56384#issuecomment-467209555
X-GitHub-Login: jules2689
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Please use `-std=c++11` compilation flag instead; maybe by adding `CXXFLAGS = "-std=c++11";` to the nix file.

Can you elaborate a bit on how this solves the issue? I can see that c++ 11 is used (as opposed to which version?)

Protobuf 3.6 is incompatible, I assume, because it uses a different C++ compiler?
