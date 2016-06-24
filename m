From: "groxxda" <groxxda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: referencing /dev/disk/by-partuuid/... in postBootCommands hangs after systemd updated from 220 to 225
Date: Fri, 24 Jun 2016 10:41:00 +0000
Message-ID: <16460.c228313724@nixpkgs.nixlore.dev>
In-Reply-To: <16460@nixpkgs.nixlore.dev>
References: <16460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16460#issuecomment-228313724
X-GitHub-Login: groxxda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe have a look at systemd-cryptsetup. I'm not sure if it helps though..
Also keep in mind that it's pretty normal that reading for example 8G from /dev/urandom takes a long time (5-10min on my machine)
