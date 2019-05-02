From: "nbardiuk" <nbardiuk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tiddlywiki: init
Date: Thu, 02 May 2019 09:13:29 +0000
Message-ID: <60436.c488601808@nixpkgs.nixlore.dev>
In-Reply-To: <60436@nixpkgs.nixlore.dev>
References: <60436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60436#issuecomment-488601808
X-GitHub-Login: nbardiuk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good question! Short answers is that wiki is saved automatically and save button is just for emergency.

TiddlyWiki has started as wiki in a single file that contains all code and wiki pages. Users supposed to open their local html file work with it and then save using save button.

It is very inconvinient so different ways to automatically syncronize wiki emerged https://tiddlywiki.com/#GettingStarted

TiddlyWiki node server is one of them. It deconstructs single html file into folder of tiddlers and serves them as webapp. This approach is more convinient for web hosting. 

The save button in a context of node server becomes an emergency backup option. It allows to quickly backup everything into single html file again.
