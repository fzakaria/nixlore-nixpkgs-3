From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd's PermissionsStartOnly is deprecated
Date: Sat, 12 Jan 2019 18:59:00 +0000
Message-ID: <53852.c453772575@nixpkgs.nixlore.dev>
In-Reply-To: <53852@nixpkgs.nixlore.dev>
References: <53852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53852#issuecomment-453772575
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For context, here are the docs that are now no longer there:

> `PermissionsStartOnly`
>
> Takes a boolean argument. If true, the permission-related execution options, as configured with `User=` and similar options (see `systemd.exec(5)` for more information), are only applied to the process started with `ExecStart=`, and not to the various other `ExecStartPre=`, `ExecStartPost=`, `ExecReload=`, `ExecStop=`, and `ExecStopPost=` commands. If `false`, the setting is applied to all configured commands the same way. Defaults to `false`.
