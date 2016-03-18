From: "yochai" <yochai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mfcj470dw: fix missing file error
Date: Fri, 18 Mar 2016 18:09:48 +0000
Message-ID: <14010.c198476625@nixpkgs.nixlore.dev>
In-Reply-To: <14010@nixpkgs.nixlore.dev>
References: <14010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14010#issuecomment-198476625
X-GitHub-Login: yochai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for the git mess, they are all squashed now.
Using package path now.

I think it might happen as the package is based upon a pre-built 32bit deb file, but I failed to find a better solution, and this solution dose work on my 64bit system.
