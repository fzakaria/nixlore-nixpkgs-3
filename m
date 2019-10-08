From: "tbenst" <tbenst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pympress: init at 1.2.0
Date: Tue, 08 Oct 2019 01:49:16 +0000
Message-ID: <62137.c539277329@nixpkgs.nixlore.dev>
In-Reply-To: <62137@nixpkgs.nixlore.dev>
References: <62137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62137#issuecomment-539277329
X-GitHub-Login: tbenst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Made changes requested, but left postInstall wrapping as video did not work without. Also, I tried adding tests in, but got stymied by a [required config file](https://github.com/Cimbali/pympress/blob/dc3b4a621896679a3d05ffae7c3aab7022d58699/pympress/config.py#L86) that is generated at runtime. Hopefully can leave that for future work as does appear satisfactorily functional. 

Edit: oops, an example layout file made it in this commit. Is there an easy way for me to copy this to ~/.config/pympress for package test, or would that break sandbox? If so the tests may work
