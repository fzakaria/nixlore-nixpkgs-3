From: "ivanovs-4" <ivanovs-4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Run NixOS inside LXC container on Ubuntu 14.04 as host
Date: Fri, 23 Mar 2018 10:55:02 +0000
Message-ID: <9735.c375622250@nixpkgs.nixlore.dev>
In-Reply-To: <9735@nixpkgs.nixlore.dev>
References: <9735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9735#issuecomment-375622250
X-GitHub-Login: ivanovs-4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for the proposed solution. It is working. Now I have a question. The container is raised, you can connect to it by `lxc exec nixos-first -- /bin/sh -l` . But you can not connect to it by `ssh`. And there is no network inside.
How to make this container suitable for use with nixops?
