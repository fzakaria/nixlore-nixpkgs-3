From: "est31" <est31@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ping6: raw socket: Operation not permitted
Date: Sun, 09 Jan 2022 11:44:32 +0000
Message-ID: <85345.c1008281949@nixpkgs.nixlore.dev>
In-Reply-To: <85345@nixpkgs.nixlore.dev>
References: <85345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85345#issuecomment-1008281949
X-GitHub-Login: est31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since filing the bug I've started using `ping -6` but that doesn't solve the problem for the ping6 command. It is I think the more popular command so many people coming from other distros will be surprised that it doesn't work. I filed this issue because I felt it made the transition to nix os harder.
