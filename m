From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rpc.statd runs as root - it shouldn't
Date: Tue, 12 Nov 2024 10:13:41 +0000
Message-ID: <63756.c2470125166@nixpkgs.nixlore.dev>
In-Reply-To: <63756@nixpkgs.nixlore.dev>
References: <63756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63756#issuecomment-2470125166
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still an issue: `Nov 12 02:03:31 collective rpc.statd[2248]: Running as root.  chown /var/lib/nfs to choose different user`
