From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Set `link_power_policy_management` default to "max_performance"
Date: Thu, 17 Dec 2015 10:43:07 +0000
Message-ID: <11767.c165417337@nixpkgs.nixlore.dev>
In-Reply-To: <11767@nixpkgs.nixlore.dev>
References: <11767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11767#issuecomment-165417337
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, if setting the link power management policy to `min_power` results in filesystem corruption, it's a kernel bug and should be fixed in the kernel. Was this issue reported upstream?
