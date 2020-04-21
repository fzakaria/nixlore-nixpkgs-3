From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Needed `/run/nginx` for nginx directory absent in 20.03
Date: Tue, 21 Apr 2020 18:43:16 +0000
Message-ID: <85706.c617344422@nixpkgs.nixlore.dev>
In-Reply-To: <85706@nixpkgs.nixlore.dev>
References: <85706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85706#issuecomment-617344422
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, the nginx systemd service does have the `RuntimeDirectory=nginx` set, so I might be looking at the wrong error
