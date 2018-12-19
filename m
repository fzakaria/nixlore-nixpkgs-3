From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/36] [WIP] deepin: updates, new packages and fixes
Date: Wed, 19 Dec 2018 03:31:11 +0000
Message-ID: <52403.c448457756@nixpkgs.nixlore.dev>
In-Reply-To: <52403@nixpkgs.nixlore.dev>
References: <52403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52403#issuecomment-448457756
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am trying to add new packages, updates and fixes for DDE in small portions, to make the PRs more manageable. Otherwise a lot of changes would pile up make them difficult to review.

I agree that can be a better approach that what I have done recently :wink: 

> At one point (I hope soon) a NixOS service to start the DDE from the login manager will also be added.

Should be easier to implement now that we have 'upstream' session support. And they seem to be compliant with that https://github.com/linuxdeepin/startdde/blob/master/misc/xsessions/deepin.desktop.in
