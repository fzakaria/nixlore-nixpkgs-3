From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 19.09 + lightdm + home-manager cannot log in
Date: Tue, 01 Oct 2019 14:42:05 +0000
Message-ID: <70142.c537069168@nixpkgs.nixlore.dev>
In-Reply-To: <70142@nixpkgs.nixlore.dev>
References: <70142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70142#issuecomment-537069168
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@worldofpeace Yup! `services.xserver.desktopManager.xterm.enable = true` fixed it. Thanks! @rycee heads up for installation instructions etc.

Now that just leaves eh missing user list, which I should open a separate issue for.
