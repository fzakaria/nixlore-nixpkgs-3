From: "madjar" <madjar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix ruby path in gitAndTools.hub
Date: Tue, 21 Oct 2014 10:07:47 +0000
Message-ID: <4575.c59905725@nixpkgs.nixlore.dev>
In-Reply-To: <4575@nixpkgs.nixlore.dev>
References: <4575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4575#issuecomment-59905725
X-GitHub-Login: madjar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I cannot reproduce you problem. The first line on my `/nix/store/j8fazj40azabllknnppbwv7yhpsfwpf6-hub-1.12.2/bin/.hub-wrapped` is `#!/nix/store/457sll8n4jkjxyqr3h5lnq1zpckf9z1j-ruby-1.9.3-p547/bin/ruby --disable-gems`. Is it the same for you ?
