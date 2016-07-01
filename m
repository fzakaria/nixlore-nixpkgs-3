From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Move nix upgrading instruction to nixpkgs manual
Date: Fri, 01 Jul 2016 04:34:27 +0000
Message-ID: <16634.c229851874@nixpkgs.nixlore.dev>
In-Reply-To: <16634@nixpkgs.nixlore.dev>
References: <16634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16634#issuecomment-229851874
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem is that none of the build artifacts linked on that hydra page work. (Hydra doesn't have binaries anymore, as @vcunat said.)

Also, the solution(s) listed in that ML thread aren't long/complicated. Maybe we can just put some instructions directly into the error message from Nix, instead of having users go visit a web page?
