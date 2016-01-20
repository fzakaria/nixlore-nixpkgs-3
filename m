From: "jgillich" <jgillich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rarcrack: init at 0.2
Date: Wed, 20 Jan 2016 20:00:39 +0000
Message-ID: <12491.c173343405@nixpkgs.nixlore.dev>
In-Reply-To: <12491@nixpkgs.nixlore.dev>
References: <12491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12491#issuecomment-173343405
X-GitHub-Login: jgillich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You need to either add `file` to `PATH` using [`makeWrapper`](https://github.com/jgillich/nixpkgs/commit/985bd0808e5f0c43cd378ac4ba1fe51575a3bbd3), or patch the path in the source code.
