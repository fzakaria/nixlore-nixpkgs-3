From: "gcerar" <gcerar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Issue with Numix icons
Date: Thu, 26 Nov 2015 16:34:31 +0000
Message-ID: <11259.c159955434@nixpkgs.nixlore.dev>
In-Reply-To: <11259@nixpkgs.nixlore.dev>
References: <11259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11259#issuecomment-159955434
X-GitHub-Login: gcerar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tnx @wedens and @bennofs for his config. The problem was missing `GDK_PIXBUF_MODULE_FILE`. 

Q: Would it be good idea to set such variable inside numix icon definition? Or somewhere else? Would it affect other packages?
