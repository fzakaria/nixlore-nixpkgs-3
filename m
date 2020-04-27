From: "amiloradovsky" <amiloradovsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coq-zorns-lemma: 8.9.0 -> 8.11.0
Date: Mon, 27 Apr 2020 23:52:10 +0000
Message-ID: <86090.c620295159@nixpkgs.nixlore.dev>
In-Reply-To: <86090@nixpkgs.nixlore.dev>
References: <86090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86090#issuecomment-620295159
X-GitHub-Login: amiloradovsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Forgot to remove versions 8.6-8.9: the latest changes are specifically to make it build with Coq 8.10+ and are breaking the compatibility with prior versions. Now all should be fine.
