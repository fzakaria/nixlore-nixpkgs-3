From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/containers: add unprivileged option
Date: Wed, 21 Aug 2019 06:21:27 +0000
Message-ID: <67130.c523314652@nixpkgs.nixlore.dev>
In-Reply-To: <67130@nixpkgs.nixlore.dev>
References: <67130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67130#issuecomment-523314652
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does machinectl shell propagate error signals? Like, if container reload failed, would that be masked?
