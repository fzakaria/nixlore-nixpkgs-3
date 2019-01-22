From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] sourcehut: init
Date: Tue, 22 Jan 2019 16:43:49 +0000
Message-ID: <54425.c456470916@nixpkgs.nixlore.dev>
In-Reply-To: <54425@nixpkgs.nixlore.dev>
References: <54425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54425#issuecomment-456470916
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was planning on splitting the modules into different files `srht/builds.nix`, `srht/dispatch.nix`, etc and having `extraConfig` in each one with all the modules imported from `srht/default.nix`.
