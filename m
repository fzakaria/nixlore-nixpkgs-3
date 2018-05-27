From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: docker has go in its closure, causing a huge closure size increase
Date: Sun, 27 May 2018 20:14:34 +0000
Message-ID: <41152.c392362865@nixpkgs.nixlore.dev>
In-Reply-To: <41152@nixpkgs.nixlore.dev>
References: <41152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41152#issuecomment-392362865
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The closure size graph should help identify the responsible commits: https://hydra.nixos.org/job/nixos/trunk-combined/nixpkgs.docker.x86_64-linux#tabs-charts
