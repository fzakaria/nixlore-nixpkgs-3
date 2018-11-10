From: "jokogr" <jokogr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to start docker service on nix vagrant VM
Date: Sat, 10 Nov 2018 18:10:44 +0000
Message-ID: <49904.c437604222@nixpkgs.nixlore.dev>
In-Reply-To: <49904@nixpkgs.nixlore.dev>
References: <49904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49904#issuecomment-437604222
X-GitHub-Login: jokogr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Might be related to #50170

Could you post the output of `systemctl status docker.service`?
