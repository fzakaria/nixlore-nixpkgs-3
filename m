From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Chromium not starting up since latest kernel update
Date: Tue, 13 Jan 2015 01:58:41 +0000
Message-ID: <5730.c69683616@nixpkgs.nixlore.dev>
In-Reply-To: <5730@nixpkgs.nixlore.dev>
References: <5730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5730#issuecomment-69683616
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wizeman: Thanks for digging into this, the reason for setting the {uid,gid}_map is to make sure we can do unprivileged chroot within a separate mount namespace. Going to look into this ASAP (possibly combined with a Chromium update).
