From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [RFC] NixOS Xorg service: should we remove `intel` from default `videoDrivers`
Date: Tue, 12 Feb 2019 05:31:32 +0000
Message-ID: <55520.c462622215@nixpkgs.nixlore.dev>
In-Reply-To: <55520@nixpkgs.nixlore.dev>
References: <55520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55520#issuecomment-462622215
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am not sure anymore if we want to provide the best out of the box experience or the most stable out of the box experience. A gap where using the latest `intel` driver means that connecting projectors to Thinkpad is black magic sounds like an argument for `modesetting` by default — maybe with a better list of tradeoffs in documentation.
