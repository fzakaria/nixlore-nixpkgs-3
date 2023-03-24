From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Provide a way to customize the xdg-user-dirs
Date: Fri, 24 Mar 2023 15:32:22 +0000
Message-ID: <33282.c1483001348@nixpkgs.nixlore.dev>
In-Reply-To: <33282@nixpkgs.nixlore.dev>
References: <33282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33282#issuecomment-1483001348
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As mentioned in the [other issue](https://github.com/NixOS/nixpkgs/issues/221604), there is a prerequisite of `environment.systemPackage = [ pkgs.xdg-user-dirs ]` and having something that runs autostart entries (which DEs like GNOME or Plasma do out of the box).
