From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Docker: fails because no /var/run/docker.sock
Date: Sun, 01 Mar 2015 18:50:25 +0000
Message-ID: <6616.c76623668@nixpkgs.nixlore.dev>
In-Reply-To: <6616@nixpkgs.nixlore.dev>
References: <6616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6616#issuecomment-76623668
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe you must enable the docker daemon for this to work (i.e., virtualisation.docker.enable = true).
