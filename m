From: "acowley" <acowley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ROS packaging
Date: Thu, 17 Nov 2016 03:49:32 +0000
Message-ID: <11713.c261148075@nixpkgs.nixlore.dev>
In-Reply-To: <11713@nixpkgs.nixlore.dev>
References: <11713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11713#issuecomment-261148075
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jyp [Here it is](https://github.com/acowley/ros2nix)

I'd like to roll-up the use of the actual `ros2nix` executable in the `ros.nix` file, but haven't done so yet so it is a two-step process. Also, do bear in mind that building everything takes a long time.

Edit: You can actually skip the first step (`stack exec`) shown in the README as I included the generated file in the repo.
