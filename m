From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bash completion errors when completing systemd units
Date: Wed, 15 Nov 2017 21:59:56 +0000
Message-ID: <7096.c344742471@nixpkgs.nixlore.dev>
In-Reply-To: <7096@nixpkgs.nixlore.dev>
References: <7096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7096#issuecomment-344742471
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can't reproduce on 17.09 with any of these :
- `sudo systemctl status <tab>` -> warning to ask if I want to display all possibilities
- `sudo systemctl status a<tab>` -> propose acpid.service / alsa-store.service / atd.service ...
- same two without sudo
- `journalctl -u <tab>`
- `journalctl -u u<tab>`
- those last two with sudo
