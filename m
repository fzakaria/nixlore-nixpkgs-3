From: "ikervagyok" <ikervagyok@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulkan applications no longer work
Date: Thu, 02 May 2019 12:11:29 +0000
Message-ID: <57770.c488648704@nixpkgs.nixlore.dev>
In-Reply-To: <57770@nixpkgs.nixlore.dev>
References: <57770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57770#issuecomment-488648704
X-GitHub-Login: ikervagyok
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@shirona can you elaborate on what you needed to do to get `nixos.steam` work with vulkan? i tried deleting `~/.cache/...` and `VK_ICD_FILENAMES=...` as mentioned above. but testing with dota2 only uses opengl for rendering. i believe it worked earlier, but i don't remember. My hardware is a lenovo thinkpad e485 with an amd apu with linux_latest on nixpkgs master/unstable.
Thank you
