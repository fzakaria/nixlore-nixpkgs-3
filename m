From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Minikube 0.22.1 (and greater?) doesn't build on Darwin due to hyperkit
Date: Sun, 08 Oct 2017 19:20:11 +0000
Message-ID: <30133.c335031155@nixpkgs.nixlore.dev>
In-Reply-To: <30133@nixpkgs.nixlore.dev>
References: <30133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30133#issuecomment-335031155
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Those headers aren't supposed to be impure so this is weird, but I guess they're semi-impure so that could explain it.

I probably won't have time to take a look for a bit, but it seems like as long as Hydra's builders stay on pre-10.13 this shouldn't cause most users too many issues unless they're on a revision that Hydra hasn't built yet.
