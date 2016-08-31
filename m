From: "lukasoyen" <lukasoyen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] A couple of vulkan utilities
Date: Wed, 31 Aug 2016 10:43:33 +0000
Message-ID: <14404.c243727024@nixpkgs.nixlore.dev>
In-Reply-To: <14404@nixpkgs.nixlore.dev>
References: <14404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14404#issuecomment-243727024
X-GitHub-Login: lukasoyen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@expipiplus1 I took the liberty to update your changes and make it work. `vulkan-loader` needs a specific version  of `glslang` and `spirv-tools`, so I downgraded them. Feel free to incorporate these changes into this PR or let me know, if I should open a new one. https://github.com/lummax/nixpkgs/tree/vulkan-loader

cc @vcunat @grahamc
