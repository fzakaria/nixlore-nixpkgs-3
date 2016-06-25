From: "carlsverre" <carlsverre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sift: init at 0.8.0
Date: Sat, 25 Jun 2016 18:15:33 +0000
Message-ID: <16500.c228563067@nixpkgs.nixlore.dev>
In-Reply-To: <16500@nixpkgs.nixlore.dev>
References: <16500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16500#issuecomment-228563067
X-GitHub-Login: carlsverre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think the nox step is needed for this.  Maybe I mis-understand the point of nox though.

As for testing on other platforms, it would be ideal to test the binary in a sandbox on my NixOS machine - but I couldn't find a pointer on how to do that.  Sounds like sandboxing is the general idea, but the link in the pull-req template doesn't seem relevant anymore?  Any pointers on easily testing here would be great.
