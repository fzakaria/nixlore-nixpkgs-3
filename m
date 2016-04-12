From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Allow customizing PS1 in myEnvFun subshell
Date: Tue, 12 Apr 2016 17:05:33 +0000
Message-ID: <5562.c209009254@nixpkgs.nixlore.dev>
In-Reply-To: <5562@nixpkgs.nixlore.dev>
References: <5562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5562#issuecomment-209009254
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does putting `export PS1="\\n\\$NIX_MYENV_NAME:[\\u@\\h:\\w] $ "` in a shellHook cover this use case?
