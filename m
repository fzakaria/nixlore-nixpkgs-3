From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix string misuse
Date: Fri, 26 Jul 2019 12:49:35 +0000
Message-ID: <65367.c515437662@nixpkgs.nixlore.dev>
In-Reply-To: <65367@nixpkgs.nixlore.dev>
References: <65367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65367#issuecomment-515437662
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The rebuilds is caused because the '' string type removes indentation, and thus the derivation is different. See e.g. https://github.com/NixOS/nixpkgs/pull/65367/files#diff-a7c4646d4130686ce08465f99cc70c97
