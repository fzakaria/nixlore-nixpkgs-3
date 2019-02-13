From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/xserver: drop intel from videoDrivers
Date: Wed, 13 Feb 2019 13:29:50 +0000
Message-ID: <55583.c463199423@nixpkgs.nixlore.dev>
In-Reply-To: <55583@nixpkgs.nixlore.dev>
References: <55583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55583#issuecomment-463199423
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OpenCL will probably stop working, also intel-gpu-tools and, as a consequence, intel-vaapi-driver will also stop working.
