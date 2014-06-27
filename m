From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] EDIT: nixos/stage-2-init: add systemdFlags option
Date: Fri, 27 Jun 2014 13:16:22 +0000
Message-ID: <3105.c47341838@nixpkgs.nixlore.dev>
In-Reply-To: <3105@nixpkgs.nixlore.dev>
References: <3105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3105#issuecomment-47341838
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually the point of a container is that you appear to have (almost) all privileges inside the container :-)

I don't object to adding `--system` per se, but running systemd in system mode when it's not PID 1 seems like the wrong thing to do.
