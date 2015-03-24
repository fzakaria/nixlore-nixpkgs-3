From: "ecraven" <ecraven@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] apache-httpd: adding subservice moodle
Date: Tue, 24 Mar 2015 09:10:53 +0000
Message-ID: <6962.c85412620@nixpkgs.nixlore.dev>
In-Reply-To: <6962@nixpkgs.nixlore.dev>
References: <6962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6962#issuecomment-85412620
X-GitHub-Login: ecraven
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Probably not, I just moved the default config file verbatim in here (as this is implied by the comment in mediawiki.nix), should I change this to generate only the necessary configuration?
You are of course right that especially with nixos, the user will _not_ be editing this file directly anyway.
