From: "VykosMolt" <VykosMolt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/olivetin: fix listen address option casing
Date: Thu, 24 Dec 2026 22:31:05 +0000
Message-ID: <560174.c8048263249@nixpkgs.nixlore.dev>
In-Reply-To: <560174@nixpkgs.nixlore.dev>
References: <560174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560174#issuecomment-8048263249
X-GitHub-Login: VykosMolt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Defelo could you have a look when you find the time? OliveTin only reads the option with a lowercase l, so the address setting did nothing. The old name still works.
