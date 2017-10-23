From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] systemd user services shouldn't run as root and other "non-interactive" users
Date: Mon, 23 Oct 2017 09:24:08 +0000
Message-ID: <30712.c338599986@nixpkgs.nixlore.dev>
In-Reply-To: <30712@nixpkgs.nixlore.dev>
References: <30712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30712#issuecomment-338599986
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's debatable whether root should be a non-interactive user. For example, `nixops ssh` logs in as root by default.
