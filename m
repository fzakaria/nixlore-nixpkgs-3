From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] taskell: 1.3.2 -> 1.4.2
Date: Thu, 02 May 2019 07:28:33 +0000
Message-ID: <60363.c488576459@nixpkgs.nixlore.dev>
In-Reply-To: <60363@nixpkgs.nixlore.dev>
References: <60363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60363#issuecomment-488576459
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

taskell 1.4.2 fails for me:

```
rm ~/.config/taskell/*
./result/bin/taskell 
taskell: /home/user/.config/taskell/config.ini: hGetContents: invalid argument (invalid byte sequence)
```

Reverting latest change.
