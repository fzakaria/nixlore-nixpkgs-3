From: "wavewave" <wavewave@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: glibc: include libnss_sss.so
Date: Sun, 02 Mar 2014 22:53:47 +0000
Message-ID: <1868.c36470659@nixpkgs.nixlore.dev>
In-Reply-To: <1868@nixpkgs.nixlore.dev>
References: <1868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1868#issuecomment-36470659
X-GitHub-Login: wavewave
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat: Thanks! It sounds right. I am looking at `nixpkgs/pkgs/applications/network/browsers/firefox/wrapper.nix`. I can make wrapper for problematic programs (ssh, git, .. usually codes using some authentication) I am closing this issue.
