From: "wedens" <wedens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kitty: install completions
Date: Thu, 07 Feb 2019 05:18:09 +0000
Message-ID: <55282.c461291553@nixpkgs.nixlore.dev>
In-Reply-To: <55282@nixpkgs.nixlore.dev>
References: <55282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55282#issuecomment-461291553
X-GitHub-Login: wedens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ma27 zsh completions will probably work if you add `environment.pathsToLink = [ "/share/zsh" ];`
