From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos: manage lid by default?
Date: Mon, 31 Aug 2015 09:22:19 +0000
Message-ID: <9571.c136311059@nixpkgs.nixlore.dev>
In-Reply-To: <9571@nixpkgs.nixlore.dev>
References: <9571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9571#issuecomment-136311059
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think there is a need to change the name of the option, but changing the default to `false` seems fine (provided we ensure that KDE etc. set it to true).
