From: "puffnfresh" <puffnfresh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: include WideVine patch to get NetFlix
Date: Mon, 19 Oct 2015 22:40:27 +0000
Message-ID: <10444.c149367749@nixpkgs.nixlore.dev>
In-Reply-To: <10444@nixpkgs.nixlore.dev>
References: <10444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10444#issuecomment-149367749
X-GitHub-Login: puffnfresh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bdimcheff good question. It'd probably be better to have the patch be unconditional since then WideVine users would just have to install a plugin, not recompile everything.

I'll see if it fails today.
