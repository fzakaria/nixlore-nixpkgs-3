From: "jokogr" <jokogr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] syncthing: use service files from upstream when possible
Date: Mon, 26 Sep 2016 09:54:00 +0000
Message-ID: <18973.c249527547@nixpkgs.nixlore.dev>
In-Reply-To: <18973@nixpkgs.nixlore.dev>
References: <18973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18973#issuecomment-249527547
X-GitHub-Login: jokogr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peterhoeg if I understand well, you delete the user service units, are they automatically exposed to users if syncthing and syncthing-inotify are added to `systemd.packages`? Secondly, why do you still have to set system services?
