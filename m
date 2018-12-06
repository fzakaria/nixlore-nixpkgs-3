From: "bennofs" <bennofs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: supplicant service doesn't restart on resume
Date: Thu, 06 Dec 2018 07:55:55 +0000
Message-ID: <51582.c444780890@nixpkgs.nixlore.dev>
In-Reply-To: <51582@nixpkgs.nixlore.dev>
References: <51582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51582#issuecomment-444780890
X-GitHub-Login: bennofs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The main problem is that as far as I know, it's not possible in systemd to reliably execute a command after resume.
