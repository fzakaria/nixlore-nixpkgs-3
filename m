From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/iperf: add openFirewall setting
Date: Thu, 04 Jul 2019 14:48:06 +0000
Message-ID: <64280.c508507824@nixpkgs.nixlore.dev>
In-Reply-To: <64280@nixpkgs.nixlore.dev>
References: <64280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64280#issuecomment-508507824
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It would mean adding a parameter to know if udp is used (else we might open a udp port for nothing). I would rather leave the PR up to someone who actually uses the UDP test.
What about assigning maintainership to you :p ?
