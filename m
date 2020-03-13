From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: referencing /dev/disk/by-partuuid/... in postBootCommands hangs after systemd updated from 220 to 225
Date: Fri, 13 Mar 2020 23:52:56 +0000
Message-ID: <16460.c598976028@nixpkgs.nixlore.dev>
In-Reply-To: <16460@nixpkgs.nixlore.dev>
References: <16460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16460#issuecomment-598976028
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As we're way after 225 and I'm not sure if someone will be able to build a recent NixOS with systemd v220 for testing purposes, so do you have a simple configuration for a VM (or a physical machine) to reproduce?
