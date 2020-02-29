From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blender: fix enableNumpy option
Date: Sat, 29 Feb 2020 14:56:59 +0000
Message-ID: <81313.c592953578@nixpkgs.nixlore.dev>
In-Reply-To: <81313@nixpkgs.nixlore.dev>
References: <81313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81313#issuecomment-592953578
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I disregarded `python.withPackages` because I assumed it is not composable, but, actually, it is. If it's composable then it looks like the better approach to use it, especially given that blender disregards PYTHONPATH by default.
