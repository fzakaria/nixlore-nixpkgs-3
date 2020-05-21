From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/doas: let wheel keepEnv by default
Date: Thu, 21 May 2020 23:38:31 +0000
Message-ID: <88546.c632399160@nixpkgs.nixlore.dev>
In-Reply-To: <88546@nixpkgs.nixlore.dev>
References: <88546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88546#issuecomment-632399160
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Those are the kind of reasons I was looking for (or maybe not looking for, depending on how you look at it). I agree with @emilazy, and will instead just keep the change (`keepEnv = true;`) in my system configuration.

Thanks all for the input.
