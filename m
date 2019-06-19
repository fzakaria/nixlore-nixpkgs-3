From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pycategories: init at 1.2.0
Date: Wed, 19 Jun 2019 20:19:12 +0000
Message-ID: <63503.c503731005@nixpkgs.nixlore.dev>
In-Reply-To: <63503@nixpkgs.nixlore.dev>
References: <63503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63503#issuecomment-503731005
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why are you not exposing `infix` as a top-level package? That way it could be used independently or by another package that depends on it.
