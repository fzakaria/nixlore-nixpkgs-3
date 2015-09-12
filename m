From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: error: The option `virtualisation.docker.storageDriver' is used but not defined.
Date: Sat, 12 Sep 2015 13:44:34 +0000
Message-ID: <9801.c139772050@nixpkgs.nixlore.dev>
In-Reply-To: <9801@nixpkgs.nixlore.dev>
References: <9801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9801#issuecomment-139772050
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, what is the default storage-driver option that docker uses if nothing is specified on the command-line? (I couldn't find it in the docker documentation.)

I find it odd that NixOS forces users to decide on something that docker itself does not.

CC @ragnard.
