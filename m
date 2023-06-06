From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] treewide: remove uses of p7zip
Date: Tue, 06 Jun 2023 08:30:36 +0000
Message-ID: <87837.c1578182001@nixpkgs.nixlore.dev>
In-Reply-To: <87837@nixpkgs.nixlore.dev>
References: <87837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87837#issuecomment-1578182001
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah sure. Probably some of these could be updated and merged but given that `p7zip` is no longer marked as insecure there's no particularly pressing reason to. On the other hand the fork we switched to doesn't seem to be keeping up with upstream 7-Zip releases so we might have to go through this dance again the next time there's a concerning CVE.
