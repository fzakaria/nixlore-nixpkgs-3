From: "jgeerds" <jgeerds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Gnome-shell regularly restarts
Date: Thu, 08 Mar 2018 16:26:12 +0000
Message-ID: <15434.c371540152@nixpkgs.nixlore.dev>
In-Reply-To: <15434@nixpkgs.nixlore.dev>
References: <15434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15434#issuecomment-371540152
X-GitHub-Login: jgeerds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This issue is pretty old and addresses Gnome 3.18 (we're now at 3.26). To be honest, I experienced similar crashes with Gnome in Debian. I think it is mostly related to gnome shell extensions but sometimes there are of course bugs in gnome-shell (or NixOS). If you still encounter this issue, please deactivate all of your gnome shell extensions and check if the issue still occurs. If so, feel free to open this issue again.
