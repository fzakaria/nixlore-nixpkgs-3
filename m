From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lightlocker: broken on second lock activation with systemd 243
Date: Tue, 01 Oct 2019 13:48:24 +0000
Message-ID: <69399.c537044613@nixpkgs.nixlore.dev>
In-Reply-To: <69399@nixpkgs.nixlore.dev>
References: <69399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/69399#issuecomment-537044613
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah right. It's because of the rewrite. So now the question is, what internal state change breaks suspend between the first and the second time.
