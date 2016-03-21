From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: apulse doesnt work w/ skype
Date: Mon, 21 Mar 2016 09:32:27 +0000
Message-ID: <13895.c199191846@nixpkgs.nixlore.dev>
In-Reply-To: <13895@nixpkgs.nixlore.dev>
References: <13895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13895#issuecomment-199191846
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could Skype depend on 32bit apulse and have a wrapper invoke it directly without having it in the user environment

Yes, I believe that's the way. Though, I don't see an easy way to detect automatically whether the user has pulseaudio or not.
