From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nginx: Check syntax also at build time
Date: Fri, 02 Mar 2018 12:06:38 +0000
Message-ID: <35395.c369904304@nixpkgs.nixlore.dev>
In-Reply-To: <35395@nixpkgs.nixlore.dev>
References: <35395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35395#issuecomment-369904304
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I would also check `sslCertificate` at nix evaluation time issuing a warning if the certificate is expiring soon and panicking if it is already expired.

That sounds pretty impure though, can that even work when building in the sandbox, where time is stopped?
