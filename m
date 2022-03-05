From: "mawis" <mawis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot enable IPv6 for docker by configuration
Date: Sat, 05 Mar 2022 18:03:11 +0000
Message-ID: <68349.c1059806873@nixpkgs.nixlore.dev>
In-Reply-To: <68349@nixpkgs.nixlore.dev>
References: <68349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68349#issuecomment-1059806873
X-GitHub-Login: mawis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @bobvanderlinden!
Thanks for the tip with using `virtualisation.docker.extraOptions`. That works very well. I'm also looking forward to use `virtualisation.docker.daemon.settings` in the next release of NixOS.
