From: "erincandescent" <erincandescent@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wmsm.app: compile in gnu89 mode
Date: Thu, 28 Sep 2017 22:13:15 +0000
Message-ID: <29909.c332978545@nixpkgs.nixlore.dev>
In-Reply-To: <29909@nixpkgs.nixlore.dev>
References: <29909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29909#issuecomment-332978545
X-GitHub-Login: erincandescent
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This will have broken when GCC5 changed the default from `-std=gnu89` to `-std=gnu11`
