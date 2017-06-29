From: "0xABAB" <0xABAB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix-daemon: Add CPU and IO weight options
Date: Thu, 29 Jun 2017 15:52:55 +0000
Message-ID: <26520.c312010126@nixpkgs.nixlore.dev>
In-Reply-To: <26520@nixpkgs.nixlore.dev>
References: <26520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26520#issuecomment-312010126
X-GitHub-Login: 0xABAB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you are just a user of the system and don't know anything about NixOS, you want it to run the daemon in such a way that you never notice it. 

If you are a user who wants to use nix-shell, because you want to develop something and you are waiting for the answer, you want it to be done as fast as possible. 

Any design which doesn't meet these two use cases is a design that isn't worth implementing.
