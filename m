From: "exarkun" <exarkun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS: qt + glx broken / segfault / "Could not initialize GLX"
Date: Sat, 01 Jan 2022 21:04:49 +0000
Message-ID: <85866.c1003618138@nixpkgs.nixlore.dev>
In-Reply-To: <85866@nixpkgs.nixlore.dev>
References: <85866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85866#issuecomment-1003618138
X-GitHub-Login: exarkun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In my case, I switched from the "nvidia" driver to the "amdgpu" driver (the system has both video cards in it) and both glxinfo and openscad are working fine now.

I don't know why glx support is missing when using the "nvidia" driver.  The web is littered with posts from people trying to solve that kind of issue on linux so I imagine there are a *ton* of possible misconfigurations that result in the situation.
