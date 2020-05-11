From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/modules/security/acme: Specify SyslogIdentifier= for systemd services
Date: Mon, 11 May 2020 10:05:07 +0000
Message-ID: <86797.c626605428@nixpkgs.nixlore.dev>
In-Reply-To: <86797@nixpkgs.nixlore.dev>
References: <86797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86797#issuecomment-626605428
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

An alternative to setting SyslogIdentifier is using service programs with short basenames. E.g. using writeShellscriptBin instead of writeShellscript.
