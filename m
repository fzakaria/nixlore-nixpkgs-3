From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [WIP] Enable Vault UI
Date: Fri, 26 Oct 2018 17:46:12 +0000
Message-ID: <49082.c433489292@nixpkgs.nixlore.dev>
In-Reply-To: <49082@nixpkgs.nixlore.dev>
References: <49082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49082#issuecomment-433489292
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 @Mic92 are there any technical downsides of including this `yarn.nix` file that I'm not overseeing, like for example evaluation time or other issues?  If not, I would prefer to merge this as is, as putting all these dependencies in `node-packages` seems non-trivial to me at this moment.  For the reasons put above in this thread.
