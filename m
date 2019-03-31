From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] miniflux: add service
Date: Sun, 31 Mar 2019 21:02:58 +0000
Message-ID: <56719.c478383582@nixpkgs.nixlore.dev>
In-Reply-To: <56719@nixpkgs.nixlore.dev>
References: <56719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56719#issuecomment-478383582
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bricewge would https://github.com/NixOS/nixpkgs/pull/57677 help (as you don't need to access postgresql through the socket in `/tmp`), or declaring databases and users through what's suggested in https://github.com/NixOS/nixpkgs/pull/56720 ?
