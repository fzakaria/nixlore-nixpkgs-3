From: "DerTim1" <DerTim1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wiki: NFS
Date: Fri, 30 Sep 2016 05:03:01 +0000
Message-ID: <13278.c250659282@nixpkgs.nixlore.dev>
In-Reply-To: <13278@nixpkgs.nixlore.dev>
References: <13278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13278#issuecomment-250659282
X-GitHub-Login: DerTim1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@garbas Yes, the current example (old wiki) is good enough with the fileSystems.NAME.options fix (list instead of single string) and an additonal hint to firewall-config. The pasted example works on my test machine (successfully imported the nfs mount with Ubuntu).
