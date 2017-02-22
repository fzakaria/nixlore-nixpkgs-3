From: "yochai" <yochai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam: openssl / libcrypto error
Date: Wed, 22 Feb 2017 02:31:13 +0000
Message-ID: <20726.c281549718@nixpkgs.nixlore.dev>
In-Reply-To: <20726@nixpkgs.nixlore.dev>
References: <20726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20726#issuecomment-281549718
X-GitHub-Login: yochai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After merging #23034 I got segmentation faults when I tried to start steam, reverting the PR solved it.
