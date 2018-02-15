From: "coretemp" <coretemp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: docker basics don't work on 17.09
Date: Thu, 15 Feb 2018 08:38:26 +0000
Message-ID: <34978.c365858733@nixpkgs.nixlore.dev>
In-Reply-To: <34978@nixpkgs.nixlore.dev>
References: <34978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34978#issuecomment-365858733
X-GitHub-Login: coretemp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These are the only parts containing docker (next to the extraGroups "docker" entry).
```
virtualisation.docker.enable = true;
virtualisation.docker.enableOnBoot = true;
```
