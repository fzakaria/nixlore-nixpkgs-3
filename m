From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] acme: create certificates in subdirectory
Date: Thu, 09 Apr 2020 07:31:01 +0000
Message-ID: <84781.c611377261@nixpkgs.nixlore.dev>
In-Reply-To: <84781@nixpkgs.nixlore.dev>
References: <84781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84781#issuecomment-611377261
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unstable and 20.03 tester will suffer from this one, because their ssl keys/certificates are recreated but I want to avoid adding migration logic for those cases to keep complexity low.
