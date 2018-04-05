From: "ck3d" <ck3d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] initial NixOS module for LIRC
Date: Thu, 05 Apr 2018 20:31:06 +0000
Message-ID: <32045.c379066974@nixpkgs.nixlore.dev>
In-Reply-To: <32045@nixpkgs.nixlore.dev>
References: <32045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32045#issuecomment-379066974
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting concept, but I could not fulfill following security requirements:
1. Only LIRC daemon should have access to LIRC devices. - I defined udev rules setting OWNER to _lirc_ for my LIRC devices.
2. Access to LIRC socket should be limited to a special group.
Did I missed something?
