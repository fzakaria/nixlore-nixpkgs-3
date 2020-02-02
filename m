From: "vdot0x23" <vdot0x23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: DNS over TLS wiki setup not working
Date: Sun, 02 Feb 2020 22:32:40 +0000
Message-ID: <79102.c581184926@nixpkgs.nixlore.dev>
In-Reply-To: <79102@nixpkgs.nixlore.dev>
References: <79102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79102#issuecomment-581184926
X-GitHub-Login: vdot0x23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello, good on you for jumping on the DNS privacy train, try:
1. Validate with wireshark/tcpdump instead (I don't know how cloudflare validates).
2. Make sure your browser is using the system's DNS, some browsers come with preset DNS servers.

Btw, i don't think this issue belongs here, as it is related to the wiki and not nixpkgs :)
