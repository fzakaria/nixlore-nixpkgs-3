From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mpv is not compiled with vaapi support
Date: Sun, 25 Jun 2017 23:59:49 +0000
Message-ID: <26786.c310937158@nixpkgs.nixlore.dev>
In-Reply-To: <26786@nixpkgs.nixlore.dev>
References: <26786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26786#issuecomment-310937158
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My two cents on my first expression on NixOS :)

I have made the `config.mpv` options a long time ago, when most of packages were configured that way; in fact, I have just followed ffmpeg expression as an example. Today we don't use `config.ffmpeg` anymore.

As far as I know, there's no policy in special about it in Nixpkgs. I will "fix" it now.
