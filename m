From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] teensyduino: add missing dependencies for teensy-loader
Date: Fri, 13 Dec 2019 06:35:47 +0000
Message-ID: <75560.r331686445@nixpkgs.nixlore.dev>
In-Reply-To: <75560@nixpkgs.nixlore.dev>
References: <75560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75560#pullrequestreview-331686445
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

udev and cairo needs to be added to the top of the file as inputs to the function.
