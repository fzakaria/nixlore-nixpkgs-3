From: "colonelpanic8" <colonelpanic8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] udiskie: fix build
Date: Wed, 06 Mar 2019 21:11:51 +0000
Message-ID: <56783.c470278374@nixpkgs.nixlore.dev>
In-Reply-To: <56783@nixpkgs.nixlore.dev>
References: <56783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56783#issuecomment-470278374
X-GitHub-Login: colonelpanic8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dotlambda I'm not 100% sure about this, but can you explain why you moved libappindicator-gtk3 out of the propagated build inputs. My recollection is that the appindicator functionality does not work without it being there
