From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] oclgrind: init at 18.3.
Date: Tue, 25 Jun 2019 15:32:41 +0000
Message-ID: <63159.r254090876@nixpkgs.nixlore.dev>
In-Reply-To: <63159@nixpkgs.nixlore.dev>
References: <63159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63159#pullrequestreview-254090876
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

A minor nit about the inputs: I think at least `cmake` should go in `nativeBuildInputs` (and I'm not sure about llvm?) though this is only really relevant for cross-compilation, so LGTM.

Reviewed-by: srhb <srhb@users.noreply.github.com>
