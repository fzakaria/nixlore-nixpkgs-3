From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: glibc 2.27 breaks locale support
Date: Tue, 24 Apr 2018 07:50:25 +0000
Message-ID: <38991.c383837383@nixpkgs.nixlore.dev>
In-Reply-To: <38991@nixpkgs.nixlore.dev>
References: <38991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38991#issuecomment-383837383
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here is one more thing to consider: people who use Nixpkgs on a host system other than NixOS may have different versions of the glibc locale installed in their system, so they'll probably end up having to set those version-specific environment variables to make everything work. This is not exactly obvious, though, and we probably need to document how to do that.
