From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulkan applications no longer work
Date: Sun, 17 Mar 2019 21:50:07 +0000
Message-ID: <57770.c473718494@nixpkgs.nixlore.dev>
In-Reply-To: <57770@nixpkgs.nixlore.dev>
References: <57770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57770#issuecomment-473718494
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

AMDVLK is not really packaged by any other distro yet.  https://repology.org/project/amdvlk/versions  so i'm not very enthusiastic (yet) about including it in NixOS. maybe our safer bet is to figure out what is wrong with `radv` in `mesa`.
