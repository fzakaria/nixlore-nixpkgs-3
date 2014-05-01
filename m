From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] More helpful message when refusing to evaluate "broken" package
Date: Thu, 01 May 2014 08:34:54 +0000
Message-ID: <2455.c41891028@nixpkgs.nixlore.dev>
In-Reply-To: <2455@nixpkgs.nixlore.dev>
References: <2455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2455#issuecomment-41891028
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The only problem with this is that it will explode the size of the evaluation errors of the nixpkgs:trunk jobset, which are already vast: http://hydra.nixos.org/jobset/nixpkgs/trunk#tabs-errors
