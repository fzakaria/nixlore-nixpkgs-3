From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Emacs does not find my home directory on non-nixos (solution: install nscd)
Date: Tue, 12 Jan 2016 22:01:29 +0000
Message-ID: <12335.c171073836@nixpkgs.nixlore.dev>
In-Reply-To: <12335@nixpkgs.nixlore.dev>
References: <12335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12335#issuecomment-171073836
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please, supply the outputs of at least

  env | grep HOME
  stat $HOME
  cat /etc/passwd | grep xyz
