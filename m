From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: networking.nameservers does not work with networkmanager
Date: Tue, 14 May 2019 07:52:50 +0000
Message-ID: <61230.c492120281@nixpkgs.nixlore.dev>
In-Reply-To: <61230@nixpkgs.nixlore.dev>
References: <61230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61230#issuecomment-492120281
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So it seems like it would be a good idea to either  use `networking.nameservers` in the networkmanager configuration or at least alert the user when `networking.nameservers` is set and networkmanager is enabled.
