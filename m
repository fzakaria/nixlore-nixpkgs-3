From: "tadfisher" <tadfisher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Allow access to /dev/net/tun inside containers
Date: Sat, 24 Sep 2016 19:28:26 +0000
Message-ID: <18822.c249382922@nixpkgs.nixlore.dev>
In-Reply-To: <18822@nixpkgs.nixlore.dev>
References: <18822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18822#issuecomment-249382922
X-GitHub-Login: tadfisher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If `DeviceAllow` were configurable from the container definition, could the OpenVPN module add the required device itself? That would solve the problem of requiring extra container-level configuration when running/not running this service.
