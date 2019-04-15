From: "outergod" <outergod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] freeipa: init at 4.4.3
Date: Mon, 15 Apr 2019 09:54:18 +0000
Message-ID: <22789.c483186739@nixpkgs.nixlore.dev>
In-Reply-To: <22789@nixpkgs.nixlore.dev>
References: <22789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22789#issuecomment-483186739
X-GitHub-Login: outergod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, so, there's a circular dependency because of curl now depending on libkrb5, which this changeset needs to be built on a proper (as opposed to bundled) version of libverto. Testing will take me a while because of the amounts of rebuilding involved.
