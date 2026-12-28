From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fex: build DLLs for ARM64 Wine
Date: Mon, 28 Dec 2026 14:41:05 +0000
Message-ID: <596488.c8153854658@nixpkgs.nixlore.dev>
In-Reply-To: <596488@nixpkgs.nixlore.dev>
References: <596488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596488#issuecomment-8153854658
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261228144105.UtAtjAKqJvTgvGftG5GMmgFV6ouWwExCStP8RaUCXK0@z>

LLVM 23 is now the default on master, and https://github.com/NixOS/nixpkgs/pull/598316 is merged. Is there anything else preventing this from moving forward? (The UCRT change could be kept, but it would be nice to drop if it since it’s apparently not required.)
