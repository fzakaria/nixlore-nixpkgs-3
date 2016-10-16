From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemctl --user is broken
Date: Sun, 16 Oct 2016 21:23:02 +0000
Message-ID: <15653.c254075979@nixpkgs.nixlore.dev>
In-Reply-To: <15653@nixpkgs.nixlore.dev>
References: <15653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15653#issuecomment-254075979
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should be set by pam_systemd on login. What is your session manager? @makefu, @michalrus
And what is the content of the corresponding pam configuration in `/etc/pam.d/<name>`
