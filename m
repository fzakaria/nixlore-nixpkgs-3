From: "kliu128" <kliu128@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kubernetes: failed pulling image "pause", pull access denied; results in failed to create pod sandbox
Date: Thu, 10 May 2018 03:06:24 +0000
Message-ID: <39833.c387938235@nixpkgs.nixlore.dev>
In-Reply-To: <39833@nixpkgs.nixlore.dev>
References: <39833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39833#issuecomment-387938235
X-GitHub-Login: kliu128
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I managed to get this working after a reboot. Perhaps `kubelet-bootstrap.service` had to be rerun? In any case, seems to work now. Hopefully the issue serves as a reference for any who need it in the future.
