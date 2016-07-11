From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: modifying a service in systemd.user.services does not cause daemon-reload
Date: Mon, 11 Jul 2016 10:07:12 +0000
Message-ID: <7326.c231693872@nixpkgs.nixlore.dev>
In-Reply-To: <7326@nixpkgs.nixlore.dev>
References: <7326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7326#issuecomment-231693872
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`restartIfChanged` should be made working as well for user services.
