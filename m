From: "disassembler" <disassembler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitea: init at 1.2.1
Date: Wed, 18 Oct 2017 12:47:38 +0000
Message-ID: <30528.c337578967@nixpkgs.nixlore.dev>
In-Reply-To: <30528@nixpkgs.nixlore.dev>
References: <30528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30528#issuecomment-337578967
X-GitHub-Login: disassembler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's a possibility at this point, but I'd be wary the further the fork diverges, the more things would be different. In this particular case, the systemd pre-start script needed to copy some locales over into the state directory to get the service to run. I also don't think upstream has any intention on keeping compatibility with gogs going forward.
