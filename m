From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Create NixOS module for spice-gtk usb redirection
Date: Tue, 19 Mar 2019 15:22:57 +0000
Message-ID: <39618.c474421046@nixpkgs.nixlore.dev>
In-Reply-To: <39618@nixpkgs.nixlore.dev>
References: <39618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39618#issuecomment-474421046
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have `spice_gtk` in my systemPackages (not sure if necessary) and `security.wrappers.spice-client-glib-usb-acl-helper.source = "${pkgs.spice_gtk}/bin/spice-client-glib-usb-acl-helper";` and it works for me.
