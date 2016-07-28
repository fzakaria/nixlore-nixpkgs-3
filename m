From: "globin" <globin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nginx: Verify that configuration is syntactically correct
Date: Thu, 28 Jul 2016 13:28:34 +0000
Message-ID: <17208.c235894143@nixpkgs.nixlore.dev>
In-Reply-To: <17208@nixpkgs.nixlore.dev>
References: <17208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17208#issuecomment-235894143
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It doesn't work at all as long as you don't build on the same machine you're running nginx on, which we for example never do, either the machine config is build on hydra or the machine is deployed via nixops.
