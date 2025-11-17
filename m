From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchurl: warn on GitHub/GitLab ref archives
Date: Mon, 17 Nov 2025 09:39:31 +0000
Message-ID: <32999.c3540816741@nixpkgs.nixlore.dev>
In-Reply-To: <32999@nixpkgs.nixlore.dev>
References: <32999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32999#issuecomment-3540816741
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding, `fetchurl` supports `urls` (meaning supports mirrors). If one is hosting code on MS GitHub/GitLab _&_ another place or multiple places, this warning isn’t good. We should want our code to have multiple copies (the *D* in DVCS).
