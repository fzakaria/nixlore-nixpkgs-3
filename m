From: "groxxda" <groxxda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] services.dbus module: more complete docstring
Date: Thu, 23 Jun 2016 15:20:28 +0000
Message-ID: <16405.c228084855@nixpkgs.nixlore.dev>
In-Reply-To: <16405@nixpkgs.nixlore.dev>
References: <16405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16405#issuecomment-228084855
X-GitHub-Login: groxxda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Basically the configs in includedir specify the interface that is provided by the service on the bus and the files in servicedir tell dbus how to start the service if it's not active.
Not sure how detailed this has to go into nixos docs though. Your change is a clear improvement already to me :+1:
