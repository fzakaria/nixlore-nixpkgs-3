From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] open-vm-tools: Fix rebooting on NixOS
Date: Mon, 23 Oct 2017 12:23:58 +0000
Message-ID: <30718.c338641681@nixpkgs.nixlore.dev>
In-Reply-To: <30718@nixpkgs.nixlore.dev>
References: <30718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30718#issuecomment-338641681
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the package itself builds fine but the first travis build fails on an unrelated issue with `cargo`. I think it will work, and it will not work less than it does now…
