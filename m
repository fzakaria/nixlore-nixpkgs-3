From: "coretemp" <coretemp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Certificates do not work inside Docker image inside nix-shell
Date: Thu, 11 Oct 2018 14:08:07 +0000
Message-ID: <48211.c428969334@nixpkgs.nixlore.dev>
In-Reply-To: <48211@nixpkgs.nixlore.dev>
References: <48211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48211#issuecomment-428969334
X-GitHub-Login: coretemp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding `cacert` as dependency seems to work.
