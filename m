From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] desktop-managers: do not leak feh to PATH
Date: Fri, 13 Oct 2017 08:49:23 +0000
Message-ID: <30286.c336391071@nixpkgs.nixlore.dev>
In-Reply-To: <30286@nixpkgs.nixlore.dev>
References: <30286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30286#issuecomment-336391071
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I’ve reverted the change, it’s not possible to assign something not called `config` or `options` to a module.

Please test changes before you PR.
