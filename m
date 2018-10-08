From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam: glXChooseVisual failed
Date: Mon, 08 Oct 2018 23:12:19 +0000
Message-ID: <47932.c428008202@nixpkgs.nixlore.dev>
In-Reply-To: <47932@nixpkgs.nixlore.dev>
References: <47932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47932#issuecomment-428008202
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jb55 I did try removing and reinstalling ~/.local/share/Steam, but it didn't make a difference.  I believe this is just a library incompatibility with libGLX after libxcb was upgraded.
