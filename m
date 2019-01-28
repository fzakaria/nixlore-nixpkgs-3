From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pantheon: init at 5.0
Date: Mon, 28 Jan 2019 04:46:22 +0000
Message-ID: <48637.c457997794@nixpkgs.nixlore.dev>
In-Reply-To: <48637@nixpkgs.nixlore.dev>
References: <48637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48637#issuecomment-457997794
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yay! I apologize if I'm using a slightly dated version, but in case it's useful...

I ran into an assert failure due to bad pname usage (this may have been reverted on master but I like it so kept it), fix was relatively straightforward.  Please apply if this looks good, or bug me and I'll make a PR or something :).

https://github.com/dtzWill/nixpkgs/commit/663293e272f7cec935901859b2d0526be1d70c49
