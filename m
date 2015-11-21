From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Change the preset networking.hostId to use `mkDefault` so it can be easily changed by the user later.
Date: Sat, 21 Nov 2015 14:12:50 +0000
Message-ID: <11185.c158645408@nixpkgs.nixlore.dev>
In-Reply-To: <11185@nixpkgs.nixlore.dev>
References: <11185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11185#issuecomment-158645408
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, the `lib` attribute is given to all modules, as it is needed for creating properties and options.
This patch looks good to me, and I see no references to hostId which might need any additional patching.

Still I think it might be good if you can provide additional documentation to ZFS to mention that the `hostId` should be changed if we want to use multiple instance (as I understand).
