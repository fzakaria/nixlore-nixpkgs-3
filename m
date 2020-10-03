From: "raphant" <raphant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: teamviewerd.service: Can't open PID file /run/teamviewerd.pid (yet?) after start: No such file or directory
Date: Sat, 03 Oct 2020 19:01:55 +0000
Message-ID: <44307.c703150393@nixpkgs.nixlore.dev>
In-Reply-To: <44307@nixpkgs.nixlore.dev>
References: <44307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44307#issuecomment-703150393
X-GitHub-Login: raphant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This happened to me after I updated Teamviewer.
I was able to get Teamviewer working using `systemctl daemon-reload` followed by `systemctl restart teamviewerd`.
The PID error still persisted in the logs even though Teamviewer worked.

5.7.17-2-MANJARO KDE
Teamviewer v15.10.5
