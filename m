From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] virtmanager: 1.4.3 -> 1.5.0, cleanup dependencies
Date: Mon, 19 Feb 2018 20:16:52 +0000
Message-ID: <35151.c366793350@nixpkgs.nixlore.dev>
In-Reply-To: <35151@nixpkgs.nixlore.dev>
References: <35151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35151#issuecomment-366793350
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@xeji We could just ignore it for now. Though if you want, you could try changing the `platforms` attribute to `unix`, libvirt is supposed to support Darwin (https://libvirt.org/).
