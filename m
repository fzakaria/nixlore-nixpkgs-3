From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: add introspection files to the libpulseaudio package
Date: Thu, 05 Mar 2020 01:06:16 +0000
Message-ID: <73463.c594973769@nixpkgs.nixlore.dev>
In-Reply-To: <73463@nixpkgs.nixlore.dev>
References: <73463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73463#issuecomment-594973769
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apparently, libpulse is not based on GObject so it does not provide introspection. It should install VAPIs though, not sure why it is not happening.
