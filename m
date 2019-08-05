From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Jupyterlab 1.0.4 fails to build, citing missing `tornado` version which exists
Date: Mon, 05 Aug 2019 02:40:39 +0000
Message-ID: <65625.c518065349@nixpkgs.nixlore.dev>
In-Reply-To: <65625@nixpkgs.nixlore.dev>
References: <65625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65625#issuecomment-518065349
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@JonathanReeve 
It might be a new dependency, so you might need to package it yourself. Just define it the same way with `buildPythonPackage`.
