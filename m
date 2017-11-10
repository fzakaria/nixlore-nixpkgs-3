From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doas: init at 6.0
Date: Fri, 10 Nov 2017 19:03:51 +0000
Message-ID: <31374.c343558495@nixpkgs.nixlore.dev>
In-Reply-To: <31374@nixpkgs.nixlore.dev>
References: <31374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31374#issuecomment-343558495
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cstrahan how do you feel about adding upstream's description and caution message as `meta.longDescription` ?

> doas is a minimal replacement for the venerable sudo. It was initially written by Ted Unangst of the OpenBSD project to provide 95% of the features of sudo with a fraction of the codebase.
> 
> This is still a work in progress! Please do not deploy yet in a critical environment! Of note, doas semantics may yet change, and I haven't performed even a trivial security audit of my additions.

Just to be extra clear that it should not be used lightly thinking it is a stable sudo-replacement.
