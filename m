From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: openvpn-<node>.service: Failed with result 'timeout'.
Date: Wed, 08 Jun 2016 11:25:50 +0000
Message-ID: <16002.c224561694@nixpkgs.nixlore.dev>
In-Reply-To: <16002@nixpkgs.nixlore.dev>
References: <16002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16002#issuecomment-224561694
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you provide some logs? Timeouts are hard to debug without a lot of information.

You can probably set global timeout, check systemd documentation.
