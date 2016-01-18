From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Emacs package updates
Date: Mon, 18 Jan 2016 22:24:27 +0000
Message-ID: <12410.c172670029@nixpkgs.nixlore.dev>
In-Reply-To: <12410@nixpkgs.nixlore.dev>
References: <12410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12410#issuecomment-172670029
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, that was not intentional. The way Melpa is structured, it's very hard to tell what packages are supposed to have stable versions, so when I generate the stable set, it's hard to tell which packages are missing and which are just unstable. I will generate that package ASAP. (When this hits Hydra, I will have a complete list of the missing packages.)
