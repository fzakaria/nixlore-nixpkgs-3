From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] activation-script module: add environment.usrbinenv option
Date: Tue, 19 Jan 2016 19:24:27 +0000
Message-ID: <12481.c172958531@nixpkgs.nixlore.dev>
In-Reply-To: <12481@nixpkgs.nixlore.dev>
References: <12481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12481#issuecomment-172958531
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@copumpkin Yes, but we're talking about NixOS modules here, not Nixpkgs in general. Now, there might be a case for re-using certain NixOS modules outside of NixOS (e.g. for building light-weight containers that are not full NixOS systems), but then we should talk about what the requirements of those environments are and whether we want to commit to supporting them.
