From: "codygman" <codygman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: X won't start with Nvidia or Nouveau drivers on GTX 860M
Date: Mon, 20 Jun 2016 13:49:12 +0000
Message-ID: <7696.c227147116@nixpkgs.nixlore.dev>
In-Reply-To: <7696@nixpkgs.nixlore.dev>
References: <7696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7696#issuecomment-227147116
X-GitHub-Login: codygman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a gtx 660M. I spent all weekend trying to get it to work again
(something I've done many times). I belive the nvidiaBeta driver is 362. I
think support for our Optimus graphics cards doesn't really work until 364.

I plan on modifying the nix expression this afternoon to test my theory.

If anyone tests it first, please let me know if it works.
On Jun 20, 2016 2:00 AM, "Davy Duperron" notifications@github.com wrote:

> Hi,
> 
> I'm a newcomer in the NixOS world (and so far that's pretty amazing!) and
> I'm also fighting against my laptop (Lenovo Z50) which has two CG (an
> Nvidia discrete one and an Intel one on the CPU). I've enabled Bumblebee
> and tried first with videoDrivers = [ "nvidia" ]; without success.
> Switching to videoDrivers = [ "intel" ]; obviously solves the issue as
> described previously but I want to find a way to get it working.
> 
> Is there any update on that topic? Thanks!
> 
> —
> You are receiving this because you commented.
> Reply to this email directly, view it on GitHub
> https://github.com/NixOS/nixpkgs/issues/7696#issuecomment-227064377, or mute
> the thread
> https://github.com/notifications/unsubscribe/AANyN0pstwEKTUq8_gmTn1G7qI09JVJ0ks5qNjqfgaJpZM4EPd01
> .
