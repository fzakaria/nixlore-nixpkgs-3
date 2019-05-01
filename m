From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [19.03] nixos/modules/networking/wg-quick Add wg-quick options support
Date: Wed, 01 May 2019 16:53:28 +0000
Message-ID: <60648.c488340354@nixpkgs.nixlore.dev>
In-Reply-To: <60648@nixpkgs.nixlore.dev>
References: <60648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60648#issuecomment-488340354
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Enabling this module changes the firewall behaviour silently.
That's not ideal in general, and worse to backport since it would change the default and expected behaviour of a stable release.
