From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Support network-namespace based wireguard vpn setup [feature request]
Date: Thu, 21 May 2020 09:30:42 +0000
Message-ID: <52411.c631985762@nixpkgs.nixlore.dev>
In-Reply-To: <52411@nixpkgs.nixlore.dev>
References: <52411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/52411#issuecomment-631985762
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI: The whole "creating the namespace, and moving the wireguard interface into the namespace" part should be much easier once https://github.com/systemd/systemd/pull/14915 has landed.
