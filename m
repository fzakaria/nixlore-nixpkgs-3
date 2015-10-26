From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Default kernel hard-locks on unstable
Date: Mon, 26 Oct 2015 10:36:26 +0000
Message-ID: <10607.c151095213@nixpkgs.nixlore.dev>
In-Reply-To: <10607@nixpkgs.nixlore.dev>
References: <10607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10607#issuecomment-151095213
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We can't upgrade since we have a policy to always use latest long-term kernel. So either this is going to be fixed upstream (and backported to our kernel) or we should downgrade to 3.18.
