From: "pstch" <pstch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/haproxy: add reloading support, use upstream service hardening
Date: Sat, 23 May 2020 16:24:53 +0000
Message-ID: <88434.c633087722@nixpkgs.nixlore.dev>
In-Reply-To: <88434@nixpkgs.nixlore.dev>
References: <88434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88434#issuecomment-633087722
X-GitHub-Login: pstch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated the PR to make the main process execute from a symlink to the binary (in `/run/haproxy/haproxy`), so that it picks up new versions.
