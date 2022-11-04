From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SANE: BJNP discovery is blocked by default firewall rules
Date: Fri, 04 Nov 2022 19:21:46 +0000
Message-ID: <28406.c1304056715@nixpkgs.nixlore.dev>
In-Reply-To: <28406@nixpkgs.nixlore.dev>
References: <28406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28406#issuecomment-1304056715
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another option is to enable `hardware.sane.extraBackends = [ pkgs.sane-airscan ];` by default. That doesn't require opening up the firewall. Ubuntu has it enable by default.
