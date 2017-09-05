From: "jasom" <jasom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tigervnc references /usr/bin/ssh for launching tunnel
Date: Tue, 05 Sep 2017 00:37:01 +0000
Message-ID: <29003.c327043517@nixpkgs.nixlore.dev>
In-Reply-To: <29003@nixpkgs.nixlore.dev>
References: <29003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29003#issuecomment-327043517
X-GitHub-Login: jasom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vyp I didn't try that, but `VNC_VIA_CMD='/run/current-system/sw/bin/ssh -f -L "$L":"$H":"$R" "$G" sleep 20` does work, which is the documented way of handling this.
