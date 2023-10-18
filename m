From: "relief-melone" <relief-melone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Docker: fails because no /var/run/docker.sock
Date: Wed, 18 Oct 2023 22:22:35 +0000
Message-ID: <6616.c1769493530@nixpkgs.nixlore.dev>
In-Reply-To: <6616@nixpkgs.nixlore.dev>
References: <6616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6616#issuecomment-1769493530
X-GitHub-Login: relief-melone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While usually signing off is enough in my case I had to restart nixos after adding me to the docker group again with
```nix
users.users.<username>.extraGroups = [ "docker" ];
```
