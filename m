From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Plank: Failed to get running applications
Date: Sat, 07 Jul 2018 16:43:06 +0000
Message-ID: <42873.c403228222@nixpkgs.nixlore.dev>
In-Reply-To: <42873@nixpkgs.nixlore.dev>
References: <42873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42873#issuecomment-403228222
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am looking into this. One problem is incorrectly `sed`ed location of units, though fixing it does not seem to be enough either. I also opened an upstream issue about the hardcoded path https://bugs.launchpad.net/bamf/+bug/1780557
