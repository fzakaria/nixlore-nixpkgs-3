From: "iblech" <iblech@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: use https for nixos.org and hydra.nixos.org
Date: Sun, 19 Apr 2020 01:41:07 +0000
Message-ID: <85516.c616003541@nixpkgs.nixlore.dev>
In-Reply-To: <85516@nixpkgs.nixlore.dev>
References: <85516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85516#issuecomment-616003541
X-GitHub-Login: iblech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for your efforts! Very appreciated.

> tarballs.nixos.org is omitted from the change because urls from there are always hashed and checked

We still leak privacy when communicating with tarballs.nixos.org over http, even if the connection cannot be tampered with because we are verifying the hashes. Hence personally I'd even support a pull request which changes also these. But the current pull request is a great start!
