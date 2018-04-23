From: "jwiegley" <jwiegley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qtmultimedia broken on darwin by gstreamer update
Date: Mon, 23 Apr 2018 07:44:56 +0000
Message-ID: <39289.c383484394@nixpkgs.nixlore.dev>
In-Reply-To: <39289@nixpkgs.nixlore.dev>
References: <39289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39289#issuecomment-383484394
X-GitHub-Login: jwiegley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree with reverting too. It's one thing to say that it's OK if unstable breaks because it's unstable, as long as it's a breakage that can be fixed fairly readily. Leaving it broken is not the definition of unstable, so I think in cases like, reverting is actually the "fix" for right now.
