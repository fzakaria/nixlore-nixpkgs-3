From: "ob7" <ob7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Set symlinks from configuration.nix
Date: Sat, 24 Jun 2017 11:34:48 +0000
Message-ID: <26808.c310833412@nixpkgs.nixlore.dev>
In-Reply-To: <26808@nixpkgs.nixlore.dev>
References: <26808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26808#issuecomment-310833412
X-GitHub-Login: ob7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure if its the preferred method, but I found a way to do this via```

boot.postBootCommands = ''
ln -s /etc/somefile /home/user/.somefile
'';
```
