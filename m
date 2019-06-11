From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-synapse: 0.99.5.2 -> 1.0.0
Date: Tue, 11 Jun 2019 18:53:19 +0000
Message-ID: <62990.c500976032@nixpkgs.nixlore.dev>
In-Reply-To: <62990@nixpkgs.nixlore.dev>
References: <62990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62990#issuecomment-500976032
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This might come with need of changes to the NixOS module, there is at least a new `federation_verify_certificates` parameter. Following the spirit of https://github.com/NixOS/rfcs/pull/42 we might rather deprecate all the options, but discussion over there isn't over yet, so maybe not deprecate now if the final decision is in the other direction in the end.

What do you think about this question?
