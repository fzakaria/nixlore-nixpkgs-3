From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haproxy: 1.7.3 -> 1.7.8
Date: Mon, 24 Jul 2017 19:22:24 +0000
Message-ID: <27622.c317527667@nixpkgs.nixlore.dev>
In-Reply-To: <27622@nixpkgs.nixlore.dev>
References: <27622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27622#issuecomment-317527667
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since the kubernetes NixOS test uses haproxy, thought I'd use that as a quick test but it times out before and after this change (and doesn't seem to be executed on Hydra), presumably it's a known problem.
