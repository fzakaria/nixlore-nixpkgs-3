From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] WIP: splitting packages into multiple outputs
Date: Fri, 30 Mar 2018 21:12:24 +0000
Message-ID: <7701.c377624477@nixpkgs.nixlore.dev>
In-Reply-To: <7701@nixpkgs.nixlore.dev>
References: <7701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7701#issuecomment-377624477
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jtojnar: I think that `buildEnv` hack was needed at that time, but I could have been wrong.  I was really swamped by all the changes (splitting something like a hundred packages).  It will certainly be better if it works without the hack.

`dev` is the default output for build inputs.  And explicitly referenced paths are put into build-time closure anyway...
