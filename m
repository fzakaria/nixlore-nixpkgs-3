From: "fadenb" <fadenb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] azure-image: remove qemu-220
Date: Wed, 10 May 2017 07:43:37 +0000
Message-ID: <25661.c300402388@nixpkgs.nixlore.dev>
In-Reply-To: <25661@nixpkgs.nixlore.dev>
References: <25661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25661#issuecomment-300402388
X-GitHub-Login: fadenb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe it is missing the  -o force_size option. See https://github.com/NixOS/nixpkgs/pull/25197#issuecomment-297228314 and the other comments. I can test this later today.
