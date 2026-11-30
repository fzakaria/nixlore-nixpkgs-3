From: "Drackrath" <Drackrath@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] heroic-unwrapped: 2.22.4 -> 3.0.0-beta.3, add Darwin support
Date: Mon, 30 Nov 2026 13:26:37 +0000
Message-ID: <593389.c7279852539@nixpkgs.nixlore.dev>
In-Reply-To: <593389@nixpkgs.nixlore.dev>
References: <593389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593389#issuecomment-7279852539
X-GitHub-Login: Drackrath
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261130132637.3Czl-Y5AQRJJ60mO7AjjuxXSVLR5yhwDD3rtkKcf4LQ@z>

> > The steam-integration will not use umu for launching, rather it drives to use the linux-runtimes from the installed steam on host/wine to run those, since the manifests already configure the runtime aswell as keeping online-features working, since umu disables those because of its own architectural limitations.
> 
> Thanks for the clarification. I'll continue testing to see if I notice any odd behavior.

I have a lot of open PR's that need to land. Testing on Beta v2 when its out would probably solve a lot of your questions.
