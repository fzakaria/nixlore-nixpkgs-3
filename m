From: "groxxda" <groxxda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: how to subscribe to security advisory notices for nixpkgs / nixos?
Date: Thu, 20 Oct 2016 21:55:06 +0000
Message-ID: <13515.c255239366@nixpkgs.nixlore.dev>
In-Reply-To: <13515@nixpkgs.nixlore.dev>
References: <13515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13515#issuecomment-255239366
X-GitHub-Login: groxxda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Every time https://github.com/NixOS/nixpkgs-channels is updated, the HEAD commit could be tagged as a release with an automatically generated release message from the the commit messages. Maybe grepping for CVE strings or something similar.. `git-notes` may also work..
That would give us the RSS feed.
