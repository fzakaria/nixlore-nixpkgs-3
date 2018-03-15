From: "aneeshusa" <aneeshusa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vagrant: broken due incorrect bundler version
Date: Thu, 15 Mar 2018 15:13:07 +0000
Message-ID: <36880.c373411011@nixpkgs.nixlore.dev>
In-Reply-To: <36880@nixpkgs.nixlore.dev>
References: <36880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36880#issuecomment-373411011
X-GitHub-Login: aneeshusa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Quick note as vagrant maintainer - I haven't dived into the depths of bundler enough to understand how vagrant is using it to manage plugins, and I don't use plugins myself, so any support in the current vagrant package for plugins is purely incidental. Happy to have help from others on improving the story around this!

I'm curious where the bundler 1.6.1 requirement is coming from - I don't see it in our gemset.nix for vagrant.
