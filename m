From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Dante improvements
Date: Tue, 17 Apr 2018 12:49:24 +0000
Message-ID: <39005.c381980286@nixpkgs.nixlore.dev>
In-Reply-To: <39005@nixpkgs.nixlore.dev>
References: <39005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39005#issuecomment-381980286
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is also `Restart=on-abnormal` or `Restart=on-failure`. I don't see why an service that exits normally should be restarted: https://www.freedesktop.org/software/systemd/man/systemd.service.html#Restart=
