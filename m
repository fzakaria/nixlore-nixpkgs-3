From: "nyanloutre" <nyanloutre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Jackett is broken: Incorrect Mono Version
Date: Sun, 09 Sep 2018 15:31:54 +0000
Message-ID: <46371.c419723850@nixpkgs.nixlore.dev>
In-Reply-To: <46371@nixpkgs.nixlore.dev>
References: <46371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46371#issuecomment-419723850
X-GitHub-Login: nyanloutre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you confirm that the version you are using is the 0.10 ?

For information what is the content of jackett.service (`systemctl cat jackett`) and the ExecStart script ?

I just checked the unstable channel and this commit is not yet included
