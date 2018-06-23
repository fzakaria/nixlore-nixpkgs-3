From: "michaelpj" <michaelpj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Systemd units associated with packages don't get picked up
Date: Sat, 23 Jun 2018 14:50:23 +0000
Message-ID: <42434.c399683966@nixpkgs.nixlore.dev>
In-Reply-To: <42434@nixpkgs.nixlore.dev>
References: <42434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42434#issuecomment-399683966
X-GitHub-Login: michaelpj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I *think* adding `/lib` to `XDG_DATA_DIRS` in `environment.profileRelativeEnvVars` should do it.
