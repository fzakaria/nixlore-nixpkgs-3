From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [19.09] firefox: mark as insecure and remove myself as maintainer
Date: Fri, 01 Nov 2019 12:16:57 +0000
Message-ID: <72126.c548768068@nixpkgs.nixlore.dev>
In-Reply-To: <72126@nixpkgs.nixlore.dev>
References: <72126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72126#issuecomment-548768068
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The set that needs overriding is quite large, so I'm for dropping the maintenance burden, as people have plenty other options:
 - ESR
 - -bin  EDIT: :thinking: or will that one require updated deps as well?
 - install from unstable channel (the individual package; later this might be easier via flakes)

Of course, if someone steps up to promise maintaining all the backports (and will keep the quality), I don't think anyone will mind.
