From: "Rotaerk" <Rotaerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Broken vulkan surface type VK_KHR_xcb_surface with nvidia_x11 version 390.48
Date: Sun, 03 Jun 2018 17:58:43 +0000
Message-ID: <39149.c394179617@nixpkgs.nixlore.dev>
In-Reply-To: <39149@nixpkgs.nixlore.dev>
References: <39149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39149#issuecomment-394179617
X-GitHub-Login: Rotaerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, I just ran across this issue.  I'm seeing it as well, but I also reported it to NVIDIA here:  https://devtalk.nvidia.com/default/topic/1036182/linux/vulkan-error-with-nvidia-linux-driver-387-12-and-later/.  (Not really clear on the difference between developer.nvidia.com and devtalk.nvidia.com, but I can't see your link.  Says membership is required.)

I didn't initially notice vulkaninfo showing 0 formats available, but indeed it does.  As my post indicates, I first noticed a failure during the call to vkGetPhysicalDeviceSurfaceFormatsKHR.
