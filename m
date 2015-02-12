From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Enable kernel configuration option FANOTIFY
Date: Thu, 12 Feb 2015 12:50:48 +0000
Message-ID: <6296.c74065461@nixpkgs.nixlore.dev>
In-Reply-To: <6296@nixpkgs.nixlore.dev>
References: <6296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6296#issuecomment-74065461
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that MSR was already built as a module so we could also add it to `boot.kernelModules`.
