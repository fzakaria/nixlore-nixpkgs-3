From: "snue" <snue@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netdata: 2.12.3 -> 2.13.1
Date: Mon, 23 Nov 2026 10:16:09 +0000
Message-ID: <590575.c7097709515@nixpkgs.nixlore.dev>
In-Reply-To: <590575@nixpkgs.nixlore.dev>
References: <590575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590575#issuecomment-7097709515
X-GitHub-Login: snue
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261123101609.935Pd1oLcdW0pSoQjtF1_GR_9F9TwpXyxeCk5DksxTg@z>

> Do we really want to enable both IPMI plugins by default on Linux?

The test logs look fine with this config. The FreeIPMI plugin loading is blocked at runtime in favor of the go plugin.
