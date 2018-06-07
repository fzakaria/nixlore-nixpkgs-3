From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] (WIP) terminfo-extra: init
Date: Thu, 07 Jun 2018 01:31:19 +0000
Message-ID: <41544.c395264173@nixpkgs.nixlore.dev>
In-Reply-To: <41544@nixpkgs.nixlore.dev>
References: <41544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41544#issuecomment-395264173
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would prefer to move terminfo stuff to its own output. That should avoid this hack. We also discussed it here:

https://github.com/NixOS/nixpkgs/issues/40404#issuecomment-388815948
