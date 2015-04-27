From: "robberer" <robberer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Blender's GPU support
Date: Mon, 27 Apr 2015 06:24:19 +0000
Message-ID: <7582.c96518865@nixpkgs.nixlore.dev>
In-Reply-To: <7582@nixpkgs.nixlore.dev>
References: <7582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7582#issuecomment-96518865
X-GitHub-Login: robberer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@manpages 

I have to start blender as user root one time to get access to the GPU.
1. start blender as user root
2. close blender
3. start blender as regular user

Note: You also have to load the nvidia_uvm kernel module.
