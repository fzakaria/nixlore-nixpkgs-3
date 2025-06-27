From: "VictorEngmarkHexagon" <VictorEngmarkHexagon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS services.gitlab-runner builds fail
Date: Fri, 27 Jun 2025 12:14:23 +0000
Message-ID: <53985.c3012819678@nixpkgs.nixlore.dev>
In-Reply-To: <53985@nixpkgs.nixlore.dev>
References: <53985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53985#issuecomment-3012819678
X-GitHub-Login: VictorEngmarkHexagon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If anyone's still hitting this issue:
> 
> `systemd.services.gitlab-runner.path = [ "/run/wrappers" ];`
> 
> solves the problem.

_Why_ does this solve the problem, though?
