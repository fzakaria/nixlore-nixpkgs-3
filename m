From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] start dhcpcd after network-interfaces
Date: Sun, 31 Aug 2014 16:36:54 +0000
Message-ID: <3899.c53993392@nixpkgs.nixlore.dev>
In-Reply-To: <3899@nixpkgs.nixlore.dev>
References: <3899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3899#issuecomment-53993392
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, we can do this as a workaround, but then there should be a comment in the source indicating that it _is_ a workaround. Adding random delays to the boot is not a real fix...

Do you have journal log output from a boot where dhcpcd failed?
