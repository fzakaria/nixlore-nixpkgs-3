From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Zim can't started: Failed running: /home/$username/zim
Date: Tue, 05 Jul 2016 07:36:03 +0000
Message-ID: <16716.c230407157@nixpkgs.nixlore.dev>
In-Reply-To: <16716@nixpkgs.nixlore.dev>
References: <16716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16716#issuecomment-230407157
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this has been addressed by 13c6b9ba8549c3db91c6f321e0413a538bce9388.

An other workaround is to run zim in stand-alone mode rather than in client/server mode (the error message reads: “failed to start server”) with `zim --standalone`.
