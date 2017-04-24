From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Handle submodules for type "either"
Date: Mon, 24 Apr 2017 08:14:32 +0000
Message-ID: <14053.c296570234@nixpkgs.nixlore.dev>
In-Reply-To: <14053@nixpkgs.nixlore.dev>
References: <14053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14053#issuecomment-296570234
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@CMCDragonkai: Yep, we now have `types.coercedTo`, which should solve this. Implementing this and pushing it to #15353.
