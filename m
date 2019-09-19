From: "matthuszagh" <matthuszagh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add the browser `next`
Date: Thu, 19 Sep 2019 07:30:14 +0000
Message-ID: <68453.c533005438@nixpkgs.nixlore.dev>
In-Reply-To: <68453@nixpkgs.nixlore.dev>
References: <68453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68453#issuecomment-533005438
X-GitHub-Login: matthuszagh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately I'm still having trouble with a blank window. I tried adding `glib-networking` to the next-gtk-webkit nix file under `propagatedBuildInputs` and moving `gsettings-desktop-schema` to be propagated as well. I also tried just installing both of these packages in my user environment.
