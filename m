From: "jameysharp" <jameysharp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vpnc does not work with systemd-resolved
Date: Sat, 13 Jul 2019 06:57:05 +0000
Message-ID: <54620.c511095936@nixpkgs.nixlore.dev>
In-Reply-To: <54620@nixpkgs.nixlore.dev>
References: <54620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54620#issuecomment-511095936
X-GitHub-Login: jameysharp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this question is related to what we're discussing in #62955, which introduces a new NixOS module for resolvconf. An open question there is, if resolvconf is supposed to be disabled, how can we be sure none of the various packages like vpnc will actually call it?
