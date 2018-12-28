From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Linking errors on `staging-next`, missing flags
Date: Fri, 28 Dec 2018 12:44:08 +0000
Message-ID: <53001.c450353835@nixpkgs.nixlore.dev>
In-Reply-To: <53001@nixpkgs.nixlore.dev>
References: <53001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53001#issuecomment-450353835
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Confirmed that was the commit.  I haven't looked deeply into this PR/issue, but I expect it will be best to patch the individual expressions, if there aren't too many, e.g. simply extend LDFLAGS for those derivations.  I wonder why the error (apparently) doesn't happen on some distributions and does on others.
