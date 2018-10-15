From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/security/misc: init
Date: Mon, 15 Oct 2018 06:57:41 +0000
Message-ID: <48439.c429729499@nixpkgs.nixlore.dev>
In-Reply-To: <48439@nixpkgs.nixlore.dev>
References: <48439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48439#issuecomment-429729499
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In this case, "disable" sounds better to me because the module doesn't provide user namespaces, it only takes them away.
