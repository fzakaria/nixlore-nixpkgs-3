From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: services.emacs.enable = true is underspecified
Date: Tue, 14 Feb 2017 15:19:06 +0000
Message-ID: <22734.c279736090@nixpkgs.nixlore.dev>
In-Reply-To: <22734@nixpkgs.nixlore.dev>
References: <22734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22734#issuecomment-279736090
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That is, if unless there's something we can do with the emacs module to fix this behavior, we need to turn our attention to why it is that sddm gets a systemd user instance and whether that can be curtailed somehow. To me, that seems to be the more interesting issue.
