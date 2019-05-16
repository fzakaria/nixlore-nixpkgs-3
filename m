From: "chreekat" <chreekat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: Sandbox the service using systemd
Date: Thu, 16 May 2019 19:40:15 +0000
Message-ID: <60646.c493204758@nixpkgs.nixlore.dev>
In-Reply-To: <60646@nixpkgs.nixlore.dev>
References: <60646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60646#issuecomment-493204758
X-GitHub-Login: chreekat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since it has been hard to implement this in the past and there are still a lot of question marks, what about making sandboxing opt-in behind some nginx.sandboxing.enable option? That way the brave can begin testing that config (the option should be copiously documented) without forcing all the problems to be found and fixed up front.
