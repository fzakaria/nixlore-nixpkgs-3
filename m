From: "sjourdois" <sjourdois@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssh: always enable with-kerberos on darwin
Date: Sun, 09 Oct 2016 17:51:10 +0000
Message-ID: <19387.c252501159@nixpkgs.nixlore.dev>
In-Reply-To: <19387@nixpkgs.nixlore.dev>
References: <19387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19387#issuecomment-252501159
X-GitHub-Login: sjourdois
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems those options were uncommented on Yosemite and commented on Sierra (dunno about El Capitan). Upgrading does not comment those lines though, so any mac coming with anything older than Sierra (or El Capitan for that matter) will have this problem. Seems I'll comment those on my system as a workaround :-)
I'm in the way of installing from scratch every OSX release I have to check.
