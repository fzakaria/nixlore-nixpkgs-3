From: "yochai" <yochai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam: openssl / libcrypto error
Date: Sun, 12 Feb 2017 21:33:10 +0000
Message-ID: <20726.c279250921@nixpkgs.nixlore.dev>
In-Reply-To: <20726@nixpkgs.nixlore.dev>
References: <20726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20726#issuecomment-279250921
X-GitHub-Login: yochai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Commenting out line 125, 
`configureFlags = [ "no-engine" ];`
in the openssl file fixed it, the game load now (might face other issues, but unrelated).
