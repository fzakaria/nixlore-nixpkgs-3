From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ATLAS on OSX
Date: Wed, 03 Jun 2015 21:04:08 +0000
Message-ID: <8146.c108615889@nixpkgs.nixlore.dev>
In-Reply-To: <8146@nixpkgs.nixlore.dev>
References: <8146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8146#issuecomment-108615889
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat Our configuration disables all the tests... that can be disabled. There are some tests which we cannot disable. At least, I couldn't figure out how to disable them (and I have managed to disable some tests which are not documented as disable-able). I am working on improving our OpenBLAS package so we can switch all the Hydra builds over to that. Besides better support for new microarchitectures (IMHO), OpenBLAS has dynamic architecture detection so that people can actually use the Hydra-built OpenBLAS for Real Work.
