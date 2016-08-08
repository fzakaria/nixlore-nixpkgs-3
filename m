From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Service Jenkins fails to start (timeout, killed by systemd)
Date: Mon, 08 Aug 2016 08:03:21 +0000
Message-ID: <14991.c238167551@nixpkgs.nixlore.dev>
In-Reply-To: <14991@nixpkgs.nixlore.dev>
References: <14991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14991#issuecomment-238167551
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Try `systemd.services.jenkins.postStart = lib.mkForce "";`.
