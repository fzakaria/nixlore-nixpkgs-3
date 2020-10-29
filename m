From: "nek0" <nek0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nondeterministic behaviour of nixos containers
Date: Thu, 29 Oct 2020 16:32:54 +0000
Message-ID: <54389.c718872482@nixpkgs.nixlore.dev>
In-Reply-To: <54389@nixpkgs.nixlore.dev>
References: <54389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54389#issuecomment-718872482
X-GitHub-Login: nek0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would like to point out, that this issue still persists. when mutliple containers get started at the same time, iptables fails to create all port forwardings neccessary.
