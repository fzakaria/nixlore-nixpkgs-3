From: "sorki" <sorki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qemu-vm: handle ide diskInterface properly
Date: Fri, 01 Jan 2027 13:51:07 +0000
Message-ID: <605056.c8282457913@nixpkgs.nixlore.dev>
In-Reply-To: <605056@nixpkgs.nixlore.dev>
References: <605056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605056#issuecomment-8282457913
X-GitHub-Login: sorki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You are right. 

Consider adopting `else if + throw` clause which you've suggested.
