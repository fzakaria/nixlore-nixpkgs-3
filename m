From: "Anton-Latukha" <Anton-Latukha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Release Notes for 18.03 do not tell how to upgrade
Date: Fri, 11 May 2018 15:56:01 +0000
Message-ID: <40351.c388405973@nixpkgs.nixlore.dev>
In-Reply-To: <40351@nixpkgs.nixlore.dev>
References: <40351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40351#issuecomment-388405973
X-GitHub-Login: Anton-Latukha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also:

`/etc/nixos/configuration.nix`:
```
  # This value determines the NixOS release with which your system is to be
  # compatible, in order to avoid breaking some software such as database
  # servers. You should change this only after NixOS release notes say you
  # should.
  system.stateVersion = "17.09"; # Did you read the comment?
```
I didn't saw when command was issued to change this.

I read the release notes, news and available information.
Waited for the command to do it, but not found one.

Anyway, couple days after release I changed "17.09" -> "18.03".
