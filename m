From: "yamafaktory" <yamafaktory@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: X won't start with Nvidia or Nouveau drivers on GTX 860M
Date: Mon, 20 Jun 2016 07:00:40 +0000
Message-ID: <7696.c227064377@nixpkgs.nixlore.dev>
In-Reply-To: <7696@nixpkgs.nixlore.dev>
References: <7696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7696#issuecomment-227064377
X-GitHub-Login: yamafaktory
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,

I'm a newcomer in the NixOS world (and so far that's pretty amazing!) and I'm also fighting against my laptop (Lenovo Z50) which has two CG (an Nvidia discrete one and an Intel one on the CPU). I've enabled Bumblebee and tried first with `videoDrivers = [ "nvidia" ];` without success. Switching to `videoDrivers = [ "intel" ];` obviously solves the issue as described previously but I want to find a way to get it working.

Is there any update on that topic? Thanks!
