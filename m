From: "garbas" <garbas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: jre requiring X11 on OSX
Date: Wed, 18 May 2016 12:10:02 +0000
Message-ID: <14163.c220007242@nixpkgs.nixlore.dev>
In-Reply-To: <14163@nixpkgs.nixlore.dev>
References: <14163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14163#issuecomment-220007242
X-GitHub-Login: garbas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@gilligan could you try building jre without X11 on darwin. if it works you can make it optional for darwin then.
