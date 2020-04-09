From: "fusion809" <fusion809@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: i3pystatus: pulseaudio module fails to work due to missing library error
Date: Thu, 09 Apr 2020 07:21:01 +0000
Message-ID: <84744.c611373282@nixpkgs.nixlore.dev>
In-Reply-To: <84744@nixpkgs.nixlore.dev>
References: <84744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/84744#issuecomment-611373282
X-GitHub-Login: fusion809
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's my i3 configs, https://github.com/fusion809/i3-configs/tree/nixos. If you put them in place, and add to ~/.i3/i3status.py a `status.register("pulseaudio")` line you should get this error.
