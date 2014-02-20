From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] checksec: version 1.5
Date: Thu, 20 Feb 2014 06:18:48 +0000
Message-ID: <1790.c35592494@nixpkgs.nixlore.dev>
In-Reply-To: <1790@nixpkgs.nixlore.dev>
References: <1790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1790#issuecomment-35592494
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wizeman Excellent, thank you! I've done this and it works much better.

I've added a patch that merely attempts to silently `modprobe configs` before checking the configuration.
