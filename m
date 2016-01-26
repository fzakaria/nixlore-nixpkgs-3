From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] VDPAU and VA-API fixes, Mesa update
Date: Tue, 26 Jan 2016 11:29:18 +0000
Message-ID: <12616.c174963600@nixpkgs.nixlore.dev>
In-Reply-To: <12616@nixpkgs.nixlore.dev>
References: <12616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12616#issuecomment-174963600
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've tested this quickly via a dirty hack of replacing `/run/opengl-driver` with `mesa_drivers`. Both `glxgears` and `glxinfo` work and `glxinfo` shows new Mesa at work. (this is for Intel driver)
