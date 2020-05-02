From: "nomeata" <nomeata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wasmtime : 0.12.0 -> 0.15.0
Date: Sat, 02 May 2020 18:26:22 +0000
Message-ID: <85602.c622995046@nixpkgs.nixlore.dev>
In-Reply-To: <85602@nixpkgs.nixlore.dev>
References: <85602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85602#issuecomment-622995046
X-GitHub-Login: nomeata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should we do the versoin bump without enabling tests? They are not enabled on master (so no regression). Or maybe only test on x86 for now?
