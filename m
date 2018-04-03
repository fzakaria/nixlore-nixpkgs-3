From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Containers: private networking broken with linux 4.14 and systemd 238
Date: Tue, 03 Apr 2018 11:09:26 +0000
Message-ID: <38341.c378213078@nixpkgs.nixlore.dev>
In-Reply-To: <38341@nixpkgs.nixlore.dev>
References: <38341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38341#issuecomment-378213078
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We pass `--enable-kernel=3.2.0` to glibc... I wouldn't be completely surprised if things still break with that, but it's not expected at least :grinning:
