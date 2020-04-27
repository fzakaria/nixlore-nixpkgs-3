From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libfido2: make builds reproducible
Date: Mon, 27 Apr 2020 18:11:58 +0000
Message-ID: <85659.c620147104@nixpkgs.nixlore.dev>
In-Reply-To: <85659@nixpkgs.nixlore.dev>
References: <85659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85659#issuecomment-620147104
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes it would be a setup hook attached to gzip so all packages use it.
