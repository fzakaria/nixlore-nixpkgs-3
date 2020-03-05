From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nginx: add EECDH+AESGCM and EDH+AESGCM SSL ciphers
Date: Thu, 05 Mar 2020 20:11:42 +0000
Message-ID: <80952.c595424437@nixpkgs.nixlore.dev>
In-Reply-To: <80952@nixpkgs.nixlore.dev>
References: <80952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80952#issuecomment-595424437
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I really think we should switch over to the Mozilla intermediate cipher set ASAP to resolve these issues in a future-proof and dependably secure way, and probably backport it to 20.03 too.

If nobody else feels like doing that I'll try and get it done within the next week.
