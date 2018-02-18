From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pinentry: add option to enable pinentry-emacs
Date: Sun, 18 Feb 2018 08:07:08 +0000
Message-ID: <34982.c366499312@nixpkgs.nixlore.dev>
In-Reply-To: <34982@nixpkgs.nixlore.dev>
References: <34982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34982#issuecomment-366499312
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there a good reason not to rely on an actual emacs but just a dummy flag? This appears to need external dependency handling, which seems a bit meh.
