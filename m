From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bot comments are distracting
Date: Fri, 16 Mar 2018 20:56:59 +0000
Message-ID: <37181.c373842866@nixpkgs.nixlore.dev>
In-Reply-To: <37181@nixpkgs.nixlore.dev>
References: <37181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37181#issuecomment-373842866
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> the goal is to have straightforward «never merge on red status» rule, and builds can, at the very least, timeout

Ok, I see the issue now.

An ugly hack around this would be to always report a build as "success" but also provide text saying that the build failed and a link to the log.
