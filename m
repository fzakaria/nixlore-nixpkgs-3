From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS in Windows Store for Windows Subsystem for Linux (WSL)
Date: Tue, 07 Apr 2020 16:14:07 +0000
Message-ID: <30391.c610480817@nixpkgs.nixlore.dev>
In-Reply-To: <30391@nixpkgs.nixlore.dev>
References: <30391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30391#issuecomment-610480817
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Systemd now has the --system flag which lets it run even if it doesn't have PID 1, so maybe all we need to do is set that flag?
