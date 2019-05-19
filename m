From: "chrissound" <chrissound@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Amdgpu driver with newest kernel has no display at all
Date: Sun, 19 May 2019 14:27:19 +0000
Message-ID: <44183.c493761850@nixpkgs.nixlore.dev>
In-Reply-To: <44183@nixpkgs.nixlore.dev>
References: <44183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44183#issuecomment-493761850
X-GitHub-Login: chrissound
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry to bump an old issue, but I seem to be observing the same behavior. For anyone who has solved this, did you need to add any relevant kernel modules / kernel parameters to get this to work or rather any additional config?

I haven't tried the package override, but I assumed as it's nearly a year old this would be on the stable channel by now? 

I've tried the `amdgpu`, `amdgpu-pro` and the `*_unfree` driver variants as well with no luck, I either get a frozen screen or no output at all (though the machine does not hang - I can SSH etc), though I can't switch TTY consoles (crtl-alt-f1 etc).
