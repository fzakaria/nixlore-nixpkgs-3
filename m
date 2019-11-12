From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTests.sddm: port to python
Date: Tue, 12 Nov 2019 17:50:10 +0000
Message-ID: <73136.c553010378@nixpkgs.nixlore.dev>
In-Reply-To: <73136@nixpkgs.nixlore.dev>
References: <73136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73136#issuecomment-553010378
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ahh, this was failing. Here was the fix needed https://github.com/NixOS/nixpkgs/commit/cf74d290aefbfacfee71f6e97dd4ef112285b48a.

Aside from that issue, we all assumed this was fine as ofborg reported the test succeded, but after further investigation the log doesn't exist and it simply reports a success 
* https://logs.nix.ci/?key=nixos/nixpkgs.73136&attempt_id=728297b1-341d-4ee2-a0aa-44340be21fcc

@grahamc I have noticed this occasionally.
