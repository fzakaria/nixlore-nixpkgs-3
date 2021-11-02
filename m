From: "yuuyins" <yuuyins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: programs.gnupg.agent.enable = true generates warnings when .gnupg does not exist
Date: Tue, 02 Nov 2021 17:14:37 +0000
Message-ID: <29331.c957959407@nixpkgs.nixlore.dev>
In-Reply-To: <29331@nixpkgs.nixlore.dev>
References: <29331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29331#issuecomment-957959407
X-GitHub-Login: yuuyins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get that when trying to login into the postgres user
```
sudo -iu postgres
gpg-connect-agent: failed to create temporary file '/var/lib/postgresql/13/.gnupg/.#lk0x0000000000b27f90.lnv-nixos.1999860': No such file or directory
gpg-connect-agent: can't connect to the agent: No such file or directory
gpg-connect-agent: error sending standard options: No agent running
```
