From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd's PermissionsStartOnly is deprecated
Date: Tue, 19 Mar 2019 17:55:31 +0000
Message-ID: <53852.c474496994@nixpkgs.nixlore.dev>
In-Reply-To: <53852@nixpkgs.nixlore.dev>
References: <53852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53852#issuecomment-474496994
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

can the location of the StateDirectory be set per unit? I'd rather have all the service information contained in the single unit rather than split to `systemd.tmpfiles.rules`. Also the naming seems quite wrong, I don't think it was intended for that purpose.
