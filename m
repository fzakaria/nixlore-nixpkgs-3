From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Use `systemd-run` for `nixos-container run` again
Date: Fri, 27 Mar 2020 13:35:51 +0000
Message-ID: <83432.c605004409@nixpkgs.nixlore.dev>
In-Reply-To: <83432@nixpkgs.nixlore.dev>
References: <83432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83432#issuecomment-605004409
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also from the `systemd-run` docs on `systemd-run --pty`:

```
  Note that machinectl(1)'s shell command is usually a better alternative for requesting a new, interactive login
           session on the local host or a local container.

```
