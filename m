From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Start session D-Bus daemon via systemd user units
Date: Tue, 06 Sep 2016 11:46:26 +0000
Message-ID: <18222.c244926236@nixpkgs.nixlore.dev>
In-Reply-To: <18222@nixpkgs.nixlore.dev>
References: <18222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18222#issuecomment-244926236
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Any reason to make this optional? If this is the recommended way to start dbus, we should just stick with that. So I would just remove the `services.xserver.startDbusSession` option altogether.
