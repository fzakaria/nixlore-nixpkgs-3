From: "Sohalt" <Sohalt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package Request: Subspace
Date: Fri, 25 Sep 2020 23:04:19 +0000
Message-ID: <88769.c699204046@nixpkgs.nixlore.dev>
In-Reply-To: <88769@nixpkgs.nixlore.dev>
References: <88769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/88769#issuecomment-699204046
X-GitHub-Login: Sohalt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've briefly looked into this and found subspace to be a fairly poor fit for NixOS. The codebase is pretty tightly coupled to their Docker deployment and of somewhat questionable quality.
Maybe Tailscale, which is already packaged for NixOS and even has a module also works for you?
