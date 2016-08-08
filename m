From: "hestela" <hestela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Service Jenkins fails to start (timeout, killed by systemd)
Date: Mon, 08 Aug 2016 04:54:11 +0000
Message-ID: <14991.c238141694@nixpkgs.nixlore.dev>
In-Reply-To: <14991@nixpkgs.nixlore.dev>
References: <14991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14991#issuecomment-238141694
X-GitHub-Login: hestela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there a way to disable postStart? The wait/curl never seems to complete with my nginx reverse proxy and https only setup. Jenkins starts up correctly and it works well until the post start script causes systemd to timeout and kill jenkins.
