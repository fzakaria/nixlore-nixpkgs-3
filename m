From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd: ship dbus system services
Date: Sat, 30 May 2020 15:01:06 +0000
Message-ID: <85855.c636342427@nixpkgs.nixlore.dev>
In-Reply-To: <85855@nixpkgs.nixlore.dev>
References: <85855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85855#issuecomment-636342427
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another symptom is:
```
$  systemd-run --user --pipe --wait env
Failed to start transient service unit: The name org.freedesktop.systemd1 was not provided by any .service files
```
