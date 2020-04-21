From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Needed `/run/nginx` for nginx directory absent in 20.03
Date: Tue, 21 Apr 2020 18:54:51 +0000
Message-ID: <85706.c617350329@nixpkgs.nixlore.dev>
In-Reply-To: <85706@nixpkgs.nixlore.dev>
References: <85706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85706#issuecomment-617350329
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Turns out it was a file permission issue all along, and that systemd removes the directory after the unit failed. Sorry for the scare and the unneeded mentions :-/
