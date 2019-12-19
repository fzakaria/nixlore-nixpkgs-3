From: "izuk" <izuk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libvirt: Failed to initialize a valid firewall backend
Date: Thu, 19 Dec 2019 15:07:31 +0000
Message-ID: <75878.c567526938@nixpkgs.nixlore.dev>
In-Reply-To: <75878@nixpkgs.nixlore.dev>
References: <75878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75878#issuecomment-567526938
X-GitHub-Login: izuk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Idea: set EBTABLES_PATH=/sbin/ebtables-legacy in libvirt config.
