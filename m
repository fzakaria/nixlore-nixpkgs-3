From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd timer units should be started / restarted on switch
Date: Mon, 02 Mar 2015 22:21:50 +0000
Message-ID: <6632.c76839513@nixpkgs.nixlore.dev>
In-Reply-To: <6632@nixpkgs.nixlore.dev>
References: <6632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6632#issuecomment-76839513
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You should make your timer wanted by `timers.target`. Then it will be started automatically by `switch-to-configuration`.
