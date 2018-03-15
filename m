From: "ravloony" <ravloony@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: autossh: systemd service doesn't get ssh agent socket path
Date: Thu, 15 Mar 2018 08:30:39 +0000
Message-ID: <17901.c373298504@nixpkgs.nixlore.dev>
In-Reply-To: <17901@nixpkgs.nixlore.dev>
References: <17901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17901#issuecomment-373298504
X-GitHub-Login: ravloony
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for the zombie resurrection, but is this still current? I have no ssh-agent socket in /run/user/1000/  and instead I use a unique ssh key for this purpose.

But, as a question, doesn't the ssh-agent go away after a while when I am not using the computer? Surely this would defeat the whole purpose of the autossh tunnel in the first place? There are probably other scenarios, but in my usage, the autossh tunnel remains connected to my server, so that I can ssh to it from elsewhere.
