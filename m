From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] RFC: Use systemd-tmpfiles to manage /etc symlinks
Date: Fri, 28 Sep 2018 13:55:48 +0000
Message-ID: <47453.c425443527@nixpkgs.nixlore.dev>
In-Reply-To: <47453@nixpkgs.nixlore.dev>
References: <47453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47453#issuecomment-425443527
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is very nice and I think it's a good first step.   I've been doing some research  myself for replacing `stage-2-init` last week.  And exactly for the same reason, namely me wanting to create immutable images reliably. Perhaps we can create a tracking issue for that goal where I can put all these brainstorm ideas?   For example,  `systemd` can do stuff like  and expanding and creating file systems, which we currently do ourselves in the activation script.  (https://www.freedesktop.org/software/systemd/man/systemd-makefs@.service.html)
