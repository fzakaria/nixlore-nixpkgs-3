From: "nckx" <nckx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [RFC] Stop writing to obsolete /proc/sys/kernel/hotplug
Date: Thu, 26 Feb 2015 20:34:48 +0000
Message-ID: <6282.c76264976@nixpkgs.nixlore.dev>
In-Reply-To: <6282@nixpkgs.nixlore.dev>
References: <6282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6282#issuecomment-76264976
X-GitHub-Login: nckx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~I seem to remember some obscure Dell driver that still requires that option, though...?~~

Never mind, that was `FW_LOADER_USER_HELPER`, not this... Pushed as 9f87f3c.
