From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/gitlab: Fix state directory permissions, clean up initializers directory
Date: Sun, 15 Sep 2019 20:18:48 +0000
Message-ID: <68721.c531596002@nixpkgs.nixlore.dev>
In-Reply-To: <68721@nixpkgs.nixlore.dev>
References: <68721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68721#issuecomment-531596002
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, so I've gone with the earlier approach of running a privileged part and an unprivileged part of the `preStart` script, but implemented it locally in the gitlab module rather than the systemd module. Does this work better for you, @globin?
