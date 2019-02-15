From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dockerTools buildImage was broken by c88337
Date: Fri, 15 Feb 2019 23:59:35 +0000
Message-ID: <55290.c464253987@nixpkgs.nixlore.dev>
In-Reply-To: <55290@nixpkgs.nixlore.dev>
References: <55290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55290#issuecomment-464253987
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@thomasjm it seems to be related to the layers ordering. If you `docker inspect` both images, you will see layers are reversed.

@thomasjm Could you check the associated PR fixes this issue?
