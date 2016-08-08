From: "globin" <globin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vagrant error when adding images since 1.8.4
Date: Mon, 08 Aug 2016 16:05:02 +0000
Message-ID: <17300.c238285139@nixpkgs.nixlore.dev>
In-Reply-To: <17300@nixpkgs.nixlore.dev>
References: <17300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17300#issuecomment-238285139
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Vagrant most probably uses a precompiled gem linking to libarchive where the newer vagrant version comes with a gem that depends on a different ABI than our current libarchive.
