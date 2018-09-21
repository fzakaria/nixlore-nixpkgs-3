From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Transmission-gtk segmentation faul on macOS
Date: Fri, 21 Sep 2018 01:34:26 +0000
Message-ID: <47094.c423385775@nixpkgs.nixlore.dev>
In-Reply-To: <47094@nixpkgs.nixlore.dev>
References: <47094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47094#issuecomment-423385775
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We have decided that icons should be picked up from environment. It should not segfault, though – on Linux it just displays placeholders. Maybe try to get debug symbols and report upstream?
