From: "EdPrado4" <EdPrado4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to start docker service on nix vagrant VM
Date: Tue, 13 Nov 2018 14:07:17 +0000
Message-ID: <49904.c438277803@nixpkgs.nixlore.dev>
In-Reply-To: <49904@nixpkgs.nixlore.dev>
References: <49904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49904#issuecomment-438277803
X-GitHub-Login: EdPrado4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Might be related to #50170
> 
> Could you post the output of `systemctl status docker.service`?

Helllo @jokogr , sure this is what I get:

```
[nix-shell:~]$ systemctl status docker.service
Unit docker.service could not be found.
```
If I try with `sudo` I get the same output, however,  when I run `sudo dockerd` it recognizes the command, getting the above mentioned result.
