From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hover: init at 0.43.0
Date: Sun, 22 Mar 2020 13:44:39 +0000
Message-ID: <80075.c602203099@nixpkgs.nixlore.dev>
In-Reply-To: <80075@nixpkgs.nixlore.dev>
References: <80075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80075#issuecomment-602203099
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My bad, I read this PR too quickly.

I found `pkgs/build-support/add-opengl-runpath/setup-hook.sh` which might be interesting. A few programs like tensorflow and blender call `addOpenGLRunpath`.
