From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ALPS TouchPad in absolute mode
Date: Thu, 16 Feb 2017 21:16:55 +0000
Message-ID: <20189.c280463317@nixpkgs.nixlore.dev>
In-Reply-To: <20189@nixpkgs.nixlore.dev>
References: <20189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20189#issuecomment-280463317
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess we can just set `services.xserver.libinput.enable = true;` by default. According to Arch wiki, the synaptics driver is deprecated / not updated anymore.
