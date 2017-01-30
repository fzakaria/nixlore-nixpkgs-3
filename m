From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vulkan-loader: 1.0.26.0 -> 1.0.39.1
Date: Mon, 30 Jan 2017 16:22:15 +0000
Message-ID: <22284.c276108691@nixpkgs.nixlore.dev>
In-Reply-To: <22284@nixpkgs.nixlore.dev>
References: <22284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22284#issuecomment-276108691
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@corngood What do you mean by "other"? If you talk about non-Nix we can add more paths but right now I think it'll still search in `/usr/share/vulkan/icd.d`.

Adding drivers in the user's profile would be difficult to implement for multilib (we have `/run/opengl-driver-32` for this, but we don't have separate 32-bit profiles). Same problem with layers.
