From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Evaluation error is blocking jobsets
Date: Tue, 31 Mar 2020 00:05:20 +0000
Message-ID: <83647.c606316561@nixpkgs.nixlore.dev>
In-Reply-To: <83647@nixpkgs.nixlore.dev>
References: <83647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83647#issuecomment-606316561
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Likely fix for the Hydra issue:

 * https://github.com/NixOS/hydra/pull/729

Once fixed, evals should show errors again.
