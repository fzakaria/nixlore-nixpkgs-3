From: "JanBessai" <JanBessai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: VirtualBox Extension Pack checksum mismatch
Date: Sun, 18 Feb 2018 16:31:02 +0000
Message-ID: <34846.c366527930@nixpkgs.nixlore.dev>
In-Reply-To: <34846@nixpkgs.nixlore.dev>
References: <34846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34846#issuecomment-366527930
X-GitHub-Login: JanBessai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the hash needs to be changed [here](
https://github.com/NixOS/nixpkgs/blob/9b726af6bd33349a2435e2b251f9b6d4b83adc82/pkgs/applications/virtualization/virtualbox/default.nix#L22) to 
`21258910250c89f6d7062cd96e53a8d855e9f8bb6a011c18de760dc5b869c68e` as mentioned above.
