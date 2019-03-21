From: "bricewge" <bricewge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tomb doesn't work with bash shell
Date: Thu, 21 Mar 2019 17:16:05 +0000
Message-ID: <57986.c475322878@nixpkgs.nixlore.dev>
In-Reply-To: <57986@nixpkgs.nixlore.dev>
References: <57986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57986#issuecomment-475322878
X-GitHub-Login: bricewge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately no. You can try it yourself with `nix-shell --pure -p tomb pinentry --command "tomb -h"`
