From: "neirenoir" <neirenoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulkan applications no longer work
Date: Sat, 16 Mar 2019 22:59:08 +0000
Message-ID: <57770.c473599575@nixpkgs.nixlore.dev>
In-Reply-To: <57770@nixpkgs.nixlore.dev>
References: <57770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57770#issuecomment-473599575
X-GitHub-Login: neirenoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@arianvp Yes, it is on NixOS Unstable. I ran your tests, and I am quite surprised to see that vkcube does actually work, both in Loris and Koi. Maybe only some instructions are failing in the latest versions? For the record, glxgears also works well in both generations. Should we update the title of the issue to leave clear it is not an issue affecting all/exclusively Vulkan applications?

I uploaded both outputs of vkinfo to a Gist, because they are huge. I also included a diff between both at the beginning. The most glaring issues are different driver versions, and different LLVM versions.
https://gist.github.com/shirona/8309e09ea15f4d99243b540e7702a3fe
