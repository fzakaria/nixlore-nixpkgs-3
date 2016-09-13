From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/45] Replace Network-interfaces.target
Date: Tue, 13 Sep 2016 06:16:24 +0000
Message-ID: <18491.c246585548@nixpkgs.nixlore.dev>
In-Reply-To: <18491@nixpkgs.nixlore.dev>
References: <18491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18491#issuecomment-246585548
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`Before` or `After` `network.target` for dhcpcd are both fine by me. It doesn't really matter because dhcpcd detects if networking and interfaces are or become available and acts accordingly.
