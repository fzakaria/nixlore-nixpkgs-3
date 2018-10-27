From: "disassembler" <disassembler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hledger: initial web/api services
Date: Sat, 27 Oct 2018 09:05:49 +0000
Message-ID: <40777.c433604087@nixpkgs.nixlore.dev>
In-Reply-To: <40777@nixpkgs.nixlore.dev>
References: <40777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40777#issuecomment-433604087
X-GitHub-Login: disassembler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peterhoeg why wouldn't you want this to run as a system-wide service? I run this on my server that I'm never logged into with an nginx proxy and a systemd user service would only start when logged in.
