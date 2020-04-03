From: "1000101" <1000101@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS services.gitlab-runner builds fail
Date: Fri, 03 Apr 2020 12:06:43 +0000
Message-ID: <53985.c608397143@nixpkgs.nixlore.dev>
In-Reply-To: <53985@nixpkgs.nixlore.dev>
References: <53985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53985#issuecomment-608397143
X-GitHub-Login: 1000101
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If anyone's still hitting this issue:

`systemd.services.gitlab-runner.path = [ "/run/wrappers" ];`

solves the problem.
