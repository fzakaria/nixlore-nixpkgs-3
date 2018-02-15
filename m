From: "evelant" <evelant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: amdgpu-pro no longer works on unstable
Date: Thu, 15 Feb 2018 22:17:36 +0000
Message-ID: <33619.c366080346@nixpkgs.nixlore.dev>
In-Reply-To: <33619@nixpkgs.nixlore.dev>
References: <33619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33619#issuecomment-366080346
X-GitHub-Login: evelant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I worked around the 30hz issue on amdgpu. It seems that amdgpu does not handle 4k@60hz over hdmi correctly. I used an active displayport to hdmi 2 converter and instantly got 60hz on my 4k tv screen.
