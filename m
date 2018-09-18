From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 18.09 Zero Hydra Failures
Date: Tue, 18 Sep 2018 16:46:28 +0000
Message-ID: <45960.c422466232@nixpkgs.nixlore.dev>
In-Reply-To: <45960@nixpkgs.nixlore.dev>
References: <45960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45960#issuecomment-422466232
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@globin has pushed another `texlive` fix to `staging-18.09`: 69da311f79f , see discussion in #46376.  
Since this triggers another mass rebuild via `gtk-doc` anyway, I have also picked #46761 to `staging-18.09` (3d949911c05b9ae317dc0d345e97e30c4c5e80d6) so future `texlive` changes don't cause mass rebuilds anymore. 

Unfortunately, this doesn't fix `zathura` yet.
