From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Add Meson/ninja setup hooks
Date: Wed, 27 Sep 2017 16:33:08 +0000
Message-ID: <28444.c332580146@nixpkgs.nixlore.dev>
In-Reply-To: <28444@nixpkgs.nixlore.dev>
References: <28444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28444#issuecomment-332580146
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat yes, I am currently adding it manually for GNOME packages but extending the setup hook would be more convenient. I did not make a pull request since I have not been sure if having a separate `mesonCheckPhase` analogous to `mesonConfigurePhase` was a good idea and what flags to pass to `meson test`. I will try to investigate later.
