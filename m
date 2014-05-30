From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkg-config: update to 0.28
Date: Fri, 30 May 2014 18:54:45 +0000
Message-ID: <2769.c44686598@nixpkgs.nixlore.dev>
In-Reply-To: <2769@nixpkgs.nixlore.dev>
References: <2769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2769#issuecomment-44686598
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No need to worry anymore. It was just this package, and the some of those deps from Requires were missing (in mpd build). Propagating them fixed it. I have no idea why it _worked_ before.
