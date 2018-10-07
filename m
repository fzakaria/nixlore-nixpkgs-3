From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-daemon service: Ensure `ssh` is on PATH. Fixes #46038.
Date: Sun, 07 Oct 2018 18:59:47 +0000
Message-ID: <46041.c427677765@nixpkgs.nixlore.dev>
In-Reply-To: <46041@nixpkgs.nixlore.dev>
References: <46041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46041#issuecomment-427677765
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ideally this would be conditional on whether distributed builds are enabled or there are any ssh:// substituters.
