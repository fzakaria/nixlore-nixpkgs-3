From: "pstch" <pstch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/haproxy: add reloading support, use upstream service hardening
Date: Sat, 23 May 2020 18:10:49 +0000
Message-ID: <88434.c633108772@nixpkgs.nixlore.dev>
In-Reply-To: <88434@nixpkgs.nixlore.dev>
References: <88434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88434#issuecomment-633108772
X-GitHub-Login: pstch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated the PR to add an indirection for the configuration file, so that it's picked up when the master process reloads.
