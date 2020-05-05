From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sway: fix gtk wrapper
Date: Tue, 05 May 2020 19:46:59 +0000
Message-ID: <86960.c624268849@nixpkgs.nixlore.dev>
In-Reply-To: <86960@nixpkgs.nixlore.dev>
References: <86960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86960#issuecomment-624268849
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@primeos You were perfectly right, the modification about `nativeBuildInputs` was not necessary at all.
