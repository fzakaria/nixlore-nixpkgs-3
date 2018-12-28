From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Linking errors on `staging-next`, missing flags
Date: Fri, 28 Dec 2018 11:11:27 +0000
Message-ID: <53001.c450342843@nixpkgs.nixlore.dev>
In-Reply-To: <53001@nixpkgs.nixlore.dev>
References: <53001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53001#issuecomment-450342843
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I find it very likely to have been triggered by #51770.  I have a local rebuild in progress verifying that (local revert of that change atop staging-next).
