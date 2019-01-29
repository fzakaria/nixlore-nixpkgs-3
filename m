From: "pmahoney" <pmahoney@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchgit: allow configuring credential.helper for private git repos
Date: Tue, 29 Jan 2019 20:46:37 +0000
Message-ID: <54826.c458700548@nixpkgs.nixlore.dev>
In-Reply-To: <54826@nixpkgs.nixlore.dev>
References: <54826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54826#issuecomment-458700548
X-GitHub-Login: pmahoney
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, I did not realize `nix.conf` supports a `netrc` file. Would be nice to make `fetchgit` piggyback on that perhaps...
