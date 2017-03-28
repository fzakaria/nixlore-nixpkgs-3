From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: running kde5 applications without kde as desktop manager
Date: Tue, 28 Mar 2017 17:59:13 +0000
Message-ID: <13715.c289853229@nixpkgs.nixlore.dev>
In-Reply-To: <13715@nixpkgs.nixlore.dev>
References: <13715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13715#issuecomment-289853229
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Adding qt56.qtbase.gtk dont work on nixos v17.03

Our Qt 5.6 build no longer supports GTK integration, but now that it is disabled, it is not necessary for applications to work correctly.
