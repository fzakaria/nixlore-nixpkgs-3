From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: VLC segfaults on opening of a file
Date: Sun, 14 Oct 2018 19:50:24 +0000
Message-ID: <45508.c429656641@nixpkgs.nixlore.dev>
In-Reply-To: <45508@nixpkgs.nixlore.dev>
References: <45508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45508#issuecomment-429656641
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the segfault was due to conflicting libraries in my system and user profile. Uninstalled vlc ("nix-env -e vlc") and used the one in my system profile and now it works (on nixos 18.09.821.4dd9cd3f69e).
