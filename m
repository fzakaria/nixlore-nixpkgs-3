From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: trouble running OpenGL applications from nixpkgs on Ubuntu 16.04
Date: Wed, 20 Sep 2017 21:40:29 +0000
Message-ID: <29615.c330989105@nixpkgs.nixlore.dev>
In-Reply-To: <29615@nixpkgs.nixlore.dev>
References: <29615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29615#issuecomment-330989105
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On NixOS opengl drivers are located at `/run/opengl-driver` I expect many packages expect to load stuff from there.
