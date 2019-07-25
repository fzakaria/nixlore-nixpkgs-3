From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssh: use ssh-keysign from PATH
Date: Thu, 25 Jul 2019 16:50:17 +0000
Message-ID: <63585.c515120977@nixpkgs.nixlore.dev>
In-Reply-To: <63585@nixpkgs.nixlore.dev>
References: <63585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63585#issuecomment-515120977
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could we instead pass this value in as an SSH configuration option, in the /etc/ssh/ssh_config file?
