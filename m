From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pass an IP address as kernel parameter?
Date: Thu, 06 Jul 2017 17:19:37 +0000
Message-ID: <27166.c313461933@nixpkgs.nixlore.dev>
In-Reply-To: <27166@nixpkgs.nixlore.dev>
References: <27166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27166#issuecomment-313461933
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can fetch the kernel command line arguments from `/proc/cmdline` and parse that.
