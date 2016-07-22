From: "acowley" <acowley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gd: 2.2.2 -> 2.2.3
Date: Fri, 22 Jul 2016 22:19:46 +0000
Message-ID: <17184.c234670911@nixpkgs.nixlore.dev>
In-Reply-To: <17184@nixpkgs.nixlore.dev>
References: <17184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17184#issuecomment-234670911
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry I couldn't get to this more quickly, but this PR needs a follow-up to take out more of the patching machinery. Namely, the last three parameters to the expression and the extra `nativeBuildInputs` on `darwin`.
