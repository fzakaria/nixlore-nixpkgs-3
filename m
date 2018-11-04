From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chrootenv: strip the binary
Date: Sun, 04 Nov 2018 11:36:10 +0000
Message-ID: <49725.c435662184@nixpkgs.nixlore.dev>
In-Reply-To: <49725@nixpkgs.nixlore.dev>
References: <49725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49725#issuecomment-435662184
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the catch! This really shouldn't override default phases. I've pushed a commit that uses Meson to build the project. Meaning, no custom phases are necessary at all. What do you think?

cc @abbradar, @jtojnar
