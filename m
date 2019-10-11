From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Switch to another configuration crashes X server
Date: Fri, 11 Oct 2019 14:32:24 +0000
Message-ID: <70954.c541089634@nixpkgs.nixlore.dev>
In-Reply-To: <70954@nixpkgs.nixlore.dev>
References: <70954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70954#issuecomment-541089634
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The output of `switch-to-configuration dry-activate` might be interesting. It's possible that a relevant systemd service is being restarted or even stopped (depending on how much the configurations differ).
