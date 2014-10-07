From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: clang-3.4 fails on NixOps deployed Hetzner machine
Date: Tue, 07 Oct 2014 11:01:11 +0000
Message-ID: <1830.c58167932@nixpkgs.nixlore.dev>
In-Reply-To: <1830@nixpkgs.nixlore.dev>
References: <1830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1830#issuecomment-58167932
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Turned out to be a problem with using clang instead of clang-wrapper.
