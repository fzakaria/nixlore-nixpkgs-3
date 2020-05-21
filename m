From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/doas: let wheel keepEnv by default
Date: Thu, 21 May 2020 23:08:43 +0000
Message-ID: <88546.c632390579@nixpkgs.nixlore.dev>
In-Reply-To: <88546@nixpkgs.nixlore.dev>
References: <88546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88546#issuecomment-632390579
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In particular it can lead to a program running as root deciding it should definitely try to create a bunch of files in your user's home directory and generally inheriting resources it ought not to.
