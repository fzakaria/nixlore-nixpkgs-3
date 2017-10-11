From: "kuznero" <kuznero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rabbit MQ management UI is not accessing when running with nixos 17.09 + docker 17.09
Date: Wed, 11 Oct 2017 11:16:38 +0000
Message-ID: <30289.c335777309@nixpkgs.nixlore.dev>
In-Reply-To: <30289@nixpkgs.nixlore.dev>
References: <30289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30289#issuecomment-335777309
X-GitHub-Login: kuznero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After downgrading from nixos 17.09 to nixos 17.03, I can see this summary:

![capture](https://user-images.githubusercontent.com/449813/31437574-0818b6ba-ae86-11e7-9483-d3c29f5591ab.PNG)

Please notice that `NetworkManager-dispatcher` and `systemd-hostnamed` services haven't been running in nixos 17.09, and only started when I rolled back to nixos 17.03. Can that be the reason for this weird behavior?
