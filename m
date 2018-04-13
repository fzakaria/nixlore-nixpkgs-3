From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Add stubby resolver daemon service module
Date: Fri, 13 Apr 2018 18:32:30 +0000
Message-ID: <38667.c381223903@nixpkgs.nixlore.dev>
In-Reply-To: <38667@nixpkgs.nixlore.dev>
References: <38667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38667#issuecomment-381223903
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Shouldn't this service be ordered before `nss-lookup.target`, like the `unbound` and `dnscrypt-proxy` services?
