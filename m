From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Reduce default value for "binary-caches-parallel-connections" from 150 to 40
Date: Wed, 26 Aug 2015 10:34:29 +0000
Message-ID: <9453.c134938754@nixpkgs.nixlore.dev>
In-Reply-To: <9453@nixpkgs.nixlore.dev>
References: <9453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9453#issuecomment-134938754
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, I wonder. In my firefox, `network.http.max-connections` is set to 256 (by upstream). Perhaps our connections are behaving differently.
