From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] switch-to-configuration.pl: Interact via DBus
Date: Tue, 22 Apr 2014 08:51:39 +0000
Message-ID: <1665.c41017105@nixpkgs.nixlore.dev>
In-Reply-To: <1665@nixpkgs.nixlore.dev>
References: <1665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1665#issuecomment-41017105
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another that occured to me is that starting units via d-bus breaks password prompts. (Systemctl spawns `systemd-tty-ask-password-agent --watch` to perform password prompts made by systemd-ask-password calls in units.)
