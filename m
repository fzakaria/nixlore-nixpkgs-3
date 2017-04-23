From: "rqcy" <rqcy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PATH not set in mksh (or sh) over non-interactive SSH connection
Date: Sun, 23 Apr 2017 13:00:40 +0000
Message-ID: <25100.c296441779@nixpkgs.nixlore.dev>
In-Reply-To: <25100@nixpkgs.nixlore.dev>
References: <25100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25100#issuecomment-296441779
X-GitHub-Login: rqcy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So the issue is that with a users having bash or zsh as default login
> shells, sshd sets the PATH correctly, but when the default shells are sh
> or mksh.

should be: […], but *not* when the default shells are sh or mksh
