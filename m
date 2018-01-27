From: "coreyoconnor" <coreyoconnor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam fails to run with nvidia binary driver on unstable and nixpkgs master
Date: Sat, 27 Jan 2018 01:55:31 +0000
Message-ID: <34271.c360950732@nixpkgs.nixlore.dev>
In-Reply-To: <34271@nixpkgs.nixlore.dev>
References: <34271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34271#issuecomment-360950732
X-GitHub-Login: coreyoconnor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,

I think I ran into this issue a few weeks back.

Does `/home/cray/.local/share/Steam/bootstrap.tar.xz` exist? If that file does exist, then does that file have write permissions for current user?

If that file does not have write permissions then try adding write permissions and re-running steam.
