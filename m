From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tarsnap-service: add persistent option for systemd timer
Date: Tue, 22 Sep 2015 14:22:59 +0000
Message-ID: <8823.c142303744@nixpkgs.nixlore.dev>
In-Reply-To: <8823@nixpkgs.nixlore.dev>
References: <8823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8823#issuecomment-142303744
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there actually a reason to make this an option? Maybe just set `timerConfig.Persistent = true` unconditionally?
