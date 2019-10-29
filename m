From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tpm2: init
Date: Tue, 29 Oct 2019 12:13:22 +0000
Message-ID: <72029.r308455581@nixpkgs.nixlore.dev>
In-Reply-To: <72029@nixpkgs.nixlore.dev>
References: <72029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72029#pullrequestreview-308455581
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I don't know much about TPM, but I'm wondering whether it's worth having some of these options. In particular I can't see a use case for changing `tssUser` and `tssGroup`, a fixed value will probably work fine, same for `abrmd.user`. `applyUdevRules` seems also like it could be an unconfigurable `true`, would anybody want to turn that off? Same for `setEnvironmentVariables`. What do you think?
