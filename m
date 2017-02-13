From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: services.emacs.enable = true is underspecified
Date: Mon, 13 Feb 2017 15:35:50 +0000
Message-ID: <22734.c279426718@nixpkgs.nixlore.dev>
In-Reply-To: <22734@nixpkgs.nixlore.dev>
References: <22734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22734#issuecomment-279426718
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As best I can understand, the idea is that you toggle `install` to only have the service available, `enable` to also enable the service for all logins with a user systemd instance. The latter is what you're seeing.
