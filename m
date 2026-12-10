From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fex: build DLLs for ARM64 Wine
Date: Thu, 10 Dec 2026 16:36:26 +0000
Message-ID: <596488.c7593101379@nixpkgs.nixlore.dev>
In-Reply-To: <596488@nixpkgs.nixlore.dev>
References: <596488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596488#issuecomment-7593101379
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261210163626.ia8DEyBwBBZUo4CQp8ZhTXqfjGc1zoWn1MPon52fwGQ@z>

> @reckenrode bug caused by [FEX-Emu/FEX#6189](https://github.com/FEX-Emu/FEX/pull/6189)

Yeah. Reverting Reverting https://github.com/FEX-Emu/FEX/commit/505d2502eb4904f124473b81946580d5472e176a fixed it for me.

> can you try this patch?

That patch also works for me.

https://github.com/user-attachments/assets/a452ac0e-258c-4cad-9a58-1e9440e994e8
