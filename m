From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP, don't merge] make-disk-image: change to be less VM-centric
Date: Tue, 17 Jan 2017 09:43:03 +0000
Message-ID: <21943.c273067542@nixpkgs.nixlore.dev>
In-Reply-To: <21943@nixpkgs.nixlore.dev>
References: <21943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21943#issuecomment-273067542
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not really in favor of this. The VM implementation works fine and doesn't require tricks like `fakechroot` or `cptofs`.
