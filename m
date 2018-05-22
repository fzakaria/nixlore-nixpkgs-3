From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zoom is broken in master
Date: Tue, 22 May 2018 10:19:19 +0000
Message-ID: <40776.c390939838@nixpkgs.nixlore.dev>
In-Reply-To: <40776@nixpkgs.nixlore.dev>
References: <40776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40776#issuecomment-390939838
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@coretemp Oh, I just noticed your system is on an 18.03 commit. I don't think you can mix and match like that because of the libglvnd changes in master. Either use zoom from 18.03 or change your system to master as well, and everything should be fine.
