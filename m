From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bento4: init at 1.5.1-624
Date: Wed, 17 Oct 2018 21:11:58 +0000
Message-ID: <47632.c430791460@nixpkgs.nixlore.dev>
In-Reply-To: <47632@nixpkgs.nixlore.dev>
References: <47632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47632#issuecomment-430791460
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 `meta.platforms = platforms.linux; meta.broken = stdenv.isAarch64;` should work.
