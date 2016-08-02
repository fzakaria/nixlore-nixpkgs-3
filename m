From: "k0ral" <k0ral@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: WebKitGtk needs an update
Date: Tue, 02 Aug 2016 19:52:45 +0000
Message-ID: <17308.c237023088@nixpkgs.nixlore.dev>
In-Reply-To: <17308@nixpkgs.nixlore.dev>
References: <17308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17308#issuecomment-237023088
X-GitHub-Login: k0ral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll try to make things move forward, one step at a time:
- upgrade from 2.10.4 to 2.10.9 (build ongoing on my side)
- have `webkitgtk` derivation point to 2.12 branch (and update all reverse-dependencies adequately)
