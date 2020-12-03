From: "sorki" <sorki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] documentation.nixos.enable: Default to false
Date: Thu, 03 Dec 2020 10:31:25 +0000
Message-ID: <83871.c737852892@nixpkgs.nixlore.dev>
In-Reply-To: <83871@nixpkgs.nixlore.dev>
References: <83871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83871#issuecomment-737852892
X-GitHub-Login: sorki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have documentation disabled on all of my arm devices as single-threaded `xsltproc` can take couple of minutes to finish.

I wonder if this gets better with the new CommonMark tooling.
