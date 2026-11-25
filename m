From: "NoobInTheNet" <NoobInTheNet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pgbackrest: 2.58.0 -> 2.60.2
Date: Wed, 25 Nov 2026 23:56:25 +0000
Message-ID: <589381.c7178223950@nixpkgs.nixlore.dev>
In-Reply-To: <589381@nixpkgs.nixlore.dev>
References: <589381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589381#issuecomment-7178223950
X-GitHub-Login: NoobInTheNet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261125235625.8RFI_fnK4iDfsOGHMfyVTCAaNS5jq12TJotNiPm1MAU@z>

Update to [my heads-up](https://github.com/NixOS/nixpkgs/pull/589381#issuecomment-7136537200): pgBackRest won't release the fix before its next patch release on 21 December. Its maintainer, advises staying on 2.58 for now, as 2.59 still has fallout ([his comment](https://github.com/pgbackrest/pgbackrest/pull/2927#issuecomment-7167459633)).

Given that, and since 26.11 has branched with 2.58.0, would it make sense to keep this PR open and move it to the December release? Your build fixes should carry over as they are, and I'd be glad to test it on x86_64-linux, aarch64-linux and aarch64-darwin when it's out.

@tcoenraad, happy to go with whatever you and the reviewers prefer 😄.
