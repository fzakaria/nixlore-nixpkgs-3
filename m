From: "bgamari" <bgamari@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bonded network not working on Packet.net
Date: Sat, 21 Mar 2020 17:23:08 +0000
Message-ID: <69360.c602075406@nixpkgs.nixlore.dev>
In-Reply-To: <69360@nixpkgs.nixlore.dev>
References: <69360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/69360#issuecomment-602075406
X-GitHub-Login: bgamari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For the record, the [workaround](https://github.com/NixOS/nixpkgs/issues/69360#issuecomment-558823357) given earlier does not work on my `c1.small.x86` instance. The timeouts persist. I have tried using the MAC addresses of both interfaces; neither work.
