From: "garbas" <garbas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add docker
Date: Sat, 25 Jan 2014 18:44:46 +0000
Message-ID: <1581.c33296398@nixpkgs.nixlore.dev>
In-Reply-To: <1581@nixpkgs.nixlore.dev>
References: <1581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1581#issuecomment-33296398
X-GitHub-Login: garbas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i sent you offlinehacker/nixpkgs/pull/1 to fix above issue when running docker as a user i get 

```
% docker pull ubuntu                                                                                                                                             !20050
2014/01/25 18:43:43 dial unix /var/run/docker.sock: no such file or directory
```

is this something we need to fix in package? or we need to create nixos service?
