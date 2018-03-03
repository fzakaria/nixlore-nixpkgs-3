From: "kragniz" <kragniz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/networking: add hostname to /etc/hosts by default
Date: Sat, 03 Mar 2018 23:28:30 +0000
Message-ID: <36261.c370188210@nixpkgs.nixlore.dev>
In-Reply-To: <36261@nixpkgs.nixlore.dev>
References: <36261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36261#issuecomment-370188210
X-GitHub-Login: kragniz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I added a new option, `networking.hostnameInHosts`, which defaults to `true`
