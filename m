From: "xurei" <xurei@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot download google-chrome 65 from servers
Date: Thu, 03 May 2018 15:49:15 +0000
Message-ID: <39916.c386342508@nixpkgs.nixlore.dev>
In-Reply-To: <39916@nixpkgs.nixlore.dev>
References: <39916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39916#issuecomment-386342508
X-GitHub-Login: xurei
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Workaround: 
I found the mising file here : http://sagasl.uccuyosl.edu.ar/mirror/dl.google.com/linux/chrome/deb/pool/main/g/google-chrome-stable/google-chrome-stable_65.0.3325.162-1_amd64.deb

And installed it manually with : `sudo nix-prefetch-url http://sagasl.uccuyosl.edu.ar/mirror/dl.google.com/linux/chrome/deb/pool/main/g/google-chrome-stable/google-chrome-stable_65.0.3325.162-1_amd64.deb`
