From: "Malix-Labs" <Malix-Labs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] lib.options: add `optionToDoc`
Date: Sat, 02 Jan 2027 11:25:13 +0000
Message-ID: <553364.c8305711032@nixpkgs.nixlore.dev>
In-Reply-To: <553364@nixpkgs.nixlore.dev>
References: <553364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553364#issuecomment-8305711032
X-GitHub-Login: Malix-Labs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20270102112513.-TF-MVge97xORIsBBfecCoerrEWTtMQvtmlGPgcf4Tc@z>

Added the goal back to the PR description

I'm using it in https://github.com/Malix-Labs/Nix_Schemas-Evaluator for flake manifest output. Compared to `optionAttrSetToDocList`, it adds tree structure, machine-readable `type`/`enum`/`additionalProperties`/`required`, and JSON `default`/`examples` instead of only prose strings

Web form UIs and LSPs live outside `lib/`, so testing against them makes sense as follow-up validation to catch schema gaps
