From: "ldesgoui" <ldesgoui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amdvlk: init at 2020.Q2.5
Date: Fri, 12 Jun 2020 15:58:40 +0000
Message-ID: <82305.c643350110@nixpkgs.nixlore.dev>
In-Reply-To: <82305@nixpkgs.nixlore.dev>
References: <82305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82305#issuecomment-643350110
X-GitHub-Login: ldesgoui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello,

Great work, this works well on my R9 390.
`vulkan-loader` will find `amd_icd64.json` if I simply add the package to `environment.systemPackages`, but it won't pick it, supposedly because it finds stuff in `/run/opengl-driver` first.
