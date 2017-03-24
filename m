From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Provide options for storing secrets outside the Nix store
Date: Fri, 24 Mar 2017 14:08:31 +0000
Message-ID: <24288.c289032210@nixpkgs.nixlore.dev>
In-Reply-To: <24288@nixpkgs.nixlore.dev>
References: <24288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24288#issuecomment-289032210
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wow, I didn't know the situation was this bad. All of these options should be removed really. It's almost as if people don't realize that the Nix store is world readable...
