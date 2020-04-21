From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libfido2: make builds reproducible
Date: Tue, 21 Apr 2020 17:57:42 +0000
Message-ID: <85659.c617320084@nixpkgs.nixlore.dev>
In-Reply-To: <85659@nixpkgs.nixlore.dev>
References: <85659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85659#issuecomment-617320084
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe `gzip` should have a setup hook that exports `GZIP="-n"`?
