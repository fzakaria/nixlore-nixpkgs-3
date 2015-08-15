From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libvirtd service sometimes fail immediately after system update
Date: Sat, 15 Aug 2015 22:50:21 +0000
Message-ID: <9266.c131462257@nixpkgs.nixlore.dev>
In-Reply-To: <9266@nixpkgs.nixlore.dev>
References: <9266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9266#issuecomment-131462257
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It might be. But normal service restarts are generally quick (I can do `sudo systemctl restart libvirtd` in <1 second). I think the issue only appears when libvirtd starts running from a new/different store path.
