From: "pasqui23" <pasqui23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Integrated terminal running zsh crash Visual Studio Code
Date: Tue, 23 Jul 2019 13:47:57 +0000
Message-ID: <65261.c514217600@nixpkgs.nixlore.dev>
In-Reply-To: <65261@nixpkgs.nixlore.dev>
References: <65261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65261#issuecomment-514217600
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On further checks,I found that `SHELL=/bin/sh code` does not give me problems. I have
```
echo $SHELL                                                     
/run/current-system/sw/bin/zsh
```
