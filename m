From: "rawtaz" <rawtaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: open-vm-tools: Shared folders not working
Date: Thu, 11 Oct 2018 22:28:11 +0000
Message-ID: <46529.c429141116@nixpkgs.nixlore.dev>
In-Reply-To: <46529@nixpkgs.nixlore.dev>
References: <46529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46529#issuecomment-429141116
X-GitHub-Login: rawtaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I spent quite a lot of time trying to understand and debug this problem. There's multiple factors involved and after touching base with some more skilled NixOS people, I've come to realize it's not straight forward to fix this :/

Unfortunately I ran out of time so for me it's currently on ice. Copy/paste works, shared folders work to mount manually, so it's not critical (for me at least). Not sure when I will revisit, but at least we got the latest `open-vm-tools` into NixOS 18.09.

I also never got a reply to https://github.com/vmware/open-vm-tools/issues/199#issuecomment-423489787 which is unfortunate.
