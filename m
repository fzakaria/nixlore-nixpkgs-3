From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell-fay haskell-fayBase
Date: Tue, 29 Apr 2014 07:19:58 +0000
Message-ID: <2294.c41647893@nixpkgs.nixlore.dev>
In-Reply-To: <2294@nixpkgs.nixlore.dev>
References: <2294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2294#issuecomment-41647893
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I thought that there might be a way to compile fay in such a way that it knows the correct path to its base library, but apparently fay doesn't support that. :-(

In that case, the only way to solve this issue is to create a wrapper for the fay binary that specifies the correct --base-path option on the command line. It would be really nice of upstream could fix their path logic instead.
