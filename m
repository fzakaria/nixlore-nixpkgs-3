From: "jraygauthier" <jraygauthier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] icon-conv-tools: init at 0.0.0
Date: Sat, 19 Mar 2016 18:42:15 +0000
Message-ID: <13905.c198764865@nixpkgs.nixlore.dev>
In-Reply-To: <13905@nixpkgs.nixlore.dev>
References: <13905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13905#issuecomment-198764865
X-GitHub-Login: jraygauthier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I is intended to be used the same way as any other build time dependency (i.e: nativeBuildInputs). `makeWrapper` has a bit the same use case but is designed differently as it doesn't require any
explicit dependencies (bash being implicitly brought into scope).
