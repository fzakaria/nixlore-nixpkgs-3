From: "JohnMH" <JohnMH@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kore: init at 2.0.0
Date: Sun, 01 Oct 2017 18:57:16 +0000
Message-ID: <29989.c333398374@nixpkgs.nixlore.dev>
In-Reply-To: <29989@nixpkgs.nixlore.dev>
References: <29989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29989#issuecomment-333398374
X-GitHub-Login: JohnMH
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@orivej Is that actually necessary? It substitutes PREFIX in before that, and PREFIX is set to $out
