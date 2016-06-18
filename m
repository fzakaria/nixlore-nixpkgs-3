From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Syncthing fails to run (declarative users?)
Date: Sat, 18 Jun 2016 17:46:23 +0000
Message-ID: <16305.c226955333@nixpkgs.nixlore.dev>
In-Reply-To: <16305@nixpkgs.nixlore.dev>
References: <16305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16305#issuecomment-226955333
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You need to quote the path: `dataDir = "/home/mrobbetts"`
