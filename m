From: "Fuuzetsu" <Fuuzetsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: add Darwin as supported platform for ffmpeg 2.x.nix
Date: Tue, 23 Sep 2014 05:32:43 +0000
Message-ID: <4117.c56477943@nixpkgs.nixlore.dev>
In-Reply-To: <4117@nixpkgs.nixlore.dev>
References: <4117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4117#issuecomment-56477943
X-GitHub-Login: Fuuzetsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you try with setting `config.ffmpeg.vaapi` to `false`? That's what pulls in `libva`. If that's all we need to do then as a workaround we could always default to `false` there on darwin. I don't have on OSX machine to test this on.
