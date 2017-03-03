From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kdenlive is marked broken
Date: Fri, 03 Mar 2017 13:34:20 +0000
Message-ID: <23399.c283953731@nixpkgs.nixlore.dev>
In-Reply-To: <23399@nixpkgs.nixlore.dev>
References: <23399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23399#issuecomment-283953731
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why does it use `phonon-backend-vlc`? If at all possible, it should use `phonon-backend-gstreamer`. They should be completely interchangable.
