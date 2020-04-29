From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openldap: enable sha2 and pbkdf2 modules
Date: Wed, 29 Apr 2020 10:34:33 +0000
Message-ID: <79286.c621118408@nixpkgs.nixlore.dev>
In-Reply-To: <79286@nixpkgs.nixlore.dev>
References: <79286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79286#issuecomment-621118408
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems `nixosTests.ldap` currently is broken (even before this PR, see #86305), so there's currently no easy way to verify this works. How did you test it?
