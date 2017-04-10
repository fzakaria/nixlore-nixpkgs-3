From: "benley" <benley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: openvpn/networkmanager: dbus message rejected errors on connect
Date: Mon, 10 Apr 2017 23:01:49 +0000
Message-ID: <24806.c293103229@nixpkgs.nixlore.dev>
In-Reply-To: <24806@nixpkgs.nixlore.dev>
References: <24806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24806#issuecomment-293103229
X-GitHub-Login: benley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The connection reset in my log snippet may actually be caused by https://github.com/NixOS/nixpkgs/issues/24808 but I suspect that the dbus rejected sends are still a problem.
