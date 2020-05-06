From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: platformio package broken (on hardened NixOS)
Date: Wed, 06 May 2020 06:51:21 +0000
Message-ID: <86993.c624474143@nixpkgs.nixlore.dev>
In-Reply-To: <86993@nixpkgs.nixlore.dev>
References: <86993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86993#issuecomment-624474143
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I might look into running it without userns, but I guess I'll just workaround this by temporarily setting the configuration.

Thanks for looking at this with me! Closing as I'm ok with the solution. You're right, I shouldn't be worried too much about this one security feature.
