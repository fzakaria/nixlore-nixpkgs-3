From: "Ralith" <Ralith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] renderdoc: 0.91 -> 1.0
Date: Sun, 08 Jul 2018 01:33:55 +0000
Message-ID: <43159.c403254904@nixpkgs.nixlore.dev>
In-Reply-To: <43159@nixpkgs.nixlore.dev>
References: <43159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43159#issuecomment-403254904
X-GitHub-Login: Ralith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the review! Addressed the issues with some simplifications. I'm not particularly happy with the chmod hack; is there a reasonable stdenvy way to copy a bunch of files while making them writable but not otherwise modifying their permissions?
