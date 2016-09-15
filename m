From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: guideline/hints for module style
Date: Thu, 15 Sep 2016 13:53:25 +0000
Message-ID: <18603.c247334275@nixpkgs.nixlore.dev>
In-Reply-To: <18603@nixpkgs.nixlore.dev>
References: <18603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18603#issuecomment-247334275
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Firewall should be opened manually, openssh is an exception. We should document that.

Overly verbose config files usually have different hooks, so you can override the whole config or just add an extra snippet.
