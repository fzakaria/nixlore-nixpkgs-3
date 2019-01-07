From: "asbachb" <asbachb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] containers: automatically use user namespaces on supporting systems
Date: Mon, 07 Jan 2019 20:49:31 +0000
Message-ID: <28425.c452076852@nixpkgs.nixlore.dev>
In-Reply-To: <28425@nixpkgs.nixlore.dev>
References: <28425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28425#issuecomment-452076852
X-GitHub-Login: asbachb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> systemd-nspawn does not even start for me at the moment. An upstream patch is required.

@Mic92 do you have a test case for that? I added the option `extraFlags = [ "-U" ];` which seems to work.
