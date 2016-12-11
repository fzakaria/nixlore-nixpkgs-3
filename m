From: "sifmelcara" <sifmelcara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boehm-gc: 7.2g -> 7.6.0
Date: Sun, 11 Dec 2016 06:57:03 +0000
Message-ID: <20929.c266266905@nixpkgs.nixlore.dev>
In-Reply-To: <20929@nixpkgs.nixlore.dev>
References: <20929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20929#issuecomment-266266905
X-GitHub-Login: sifmelcara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, here is a issue about updating boehm-gc to 7.6.0. #20753
It would be good if you can take a look at @dezgeg 's comment.
Correct me if I'm wrong, you may want to move pkgconfig to nativeBuildInputs and remove the cygwin patch.
