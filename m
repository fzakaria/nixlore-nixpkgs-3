From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: meson: Consider switching builder to backend-agnostic compile command
Date: Mon, 27 Apr 2020 16:39:46 +0000
Message-ID: <85441.c620099505@nixpkgs.nixlore.dev>
In-Reply-To: <85441@nixpkgs.nixlore.dev>
References: <85441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85441#issuecomment-620099505
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, I see now. I think it's well possible that these systems switch from being just "configurators" to being "the build system", with `make` and `ninja` being implementation details.
