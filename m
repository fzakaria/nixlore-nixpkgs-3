From: "joelmo" <joelmo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xserver.displayManager: lightdm as default
Date: Fri, 01 Apr 2016 10:12:02 +0000
Message-ID: <12690.c204338409@nixpkgs.nixlore.dev>
In-Reply-To: <12690@nixpkgs.nixlore.dev>
References: <12690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12690#issuecomment-204338409
X-GitHub-Login: joelmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This clone of SLIM looks it will be able to change session: https://github.com/data-modul/slim/commit/741e43960a4ea3a8bc230b1f599311d800c2cc83

And the slim project is not completely abandoned, there are people caring about it: https://github.com/data-modul/slim/network (last commit some week ago)
Commits to LightDM and SDDM are more frequent but I think unmaintained does't have much meaning here.

The question is: do you optimize for popularity or closure size?
And seeing which default is most popular among NixOS users is probably impossible. Having statistics from hydra would help.
