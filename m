From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pipenv broken on nixos-19.09
Date: Mon, 11 Nov 2019 23:43:49 +0000
Message-ID: <73254.c552668560@nixpkgs.nixlore.dev>
In-Reply-To: <73254@nixpkgs.nixlore.dev>
References: <73254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73254#issuecomment-552668560
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

try doing `nix-shell --pure --run 'unset PYTHONPATH; pipenv install requests'
