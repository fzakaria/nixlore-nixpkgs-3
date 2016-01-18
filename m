From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add volume and cd events to acpid configuration
Date: Mon, 18 Jan 2016 10:33:50 +0000
Message-ID: <12441.c172492614@nixpkgs.nixlore.dev>
In-Reply-To: <12441@nixpkgs.nixlore.dev>
References: <12441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12441#issuecomment-172492614
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, this seems extremely specific to me. I mean, why do we have options for these specific keys but not the ~100 other keys? Also, isn't acpid kind of deprecated? Having things happen when keys are pressed seems more like a job for the desktop environment.
