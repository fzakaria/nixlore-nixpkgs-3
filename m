From: "juselius" <juselius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Make kubernetes dns addon more configurable
Date: Fri, 15 Feb 2019 15:31:30 +0000
Message-ID: <55834.c464091486@nixpkgs.nixlore.dev>
In-Reply-To: <55834@nixpkgs.nixlore.dev>
References: <55834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55834#issuecomment-464091486
X-GitHub-Login: juselius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@johanot Well, yes and no. It's much easier to track nixos when a) all you have to do is delete the deployment and configmap to get the new defaults b) ad you have a patch yaml for local  changes. But I see the problem now. Everybody _without_ local modifications end up in dire straits.  Would a an option e.g. "allowLocalChanges" make the patch more palatable?
