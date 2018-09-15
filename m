From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: modifying a service in systemd.user.services does not cause daemon-reload
Date: Sat, 15 Sep 2018 17:50:15 +0000
Message-ID: <7326.c421606860@nixpkgs.nixlore.dev>
In-Reply-To: <7326@nixpkgs.nixlore.dev>
References: <7326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7326#issuecomment-421606860
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this should be fixed now. Since #44990 `switch-to-configuration.pl` performs a `daemon-reload` for user services.
