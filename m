From: "dmmarkov" <dmmarkov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ccacheWrapper broken
Date: Fri, 20 Jan 2017 08:26:31 +0000
Message-ID: <21984.c274007641@nixpkgs.nixlore.dev>
In-Reply-To: <21984@nixpkgs.nixlore.dev>
References: <21984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21984#issuecomment-274007641
X-GitHub-Login: dmmarkov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`ccacheWrapper` is the wrapper that defined in all-packages.nix with example of usage. After PR https://github.com/NixOS/nixpkgs/pull/21415 it became broken.  
@Ericson2314, I think that previous stage should affected by overrides. If you do it, I can cherry-pick this commit and test this changes in my project. After that I can write feedback here about the changes.
