From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] x11docker: init at 5.4.1
Date: Wed, 13 Feb 2019 21:11:01 +0000
Message-ID: <55723.c463372611@nixpkgs.nixlore.dev>
In-Reply-To: <55723@nixpkgs.nixlore.dev>
References: <55723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55723#issuecomment-463372611
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You also need to patch shebangs

this will come for free by not using `phases = ` which disables the default fixupPhase.
