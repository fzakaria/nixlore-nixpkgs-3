From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlab: Get rid of most 'already initialized constant'-warnings
Date: Sun, 20 Oct 2019 12:08:25 +0000
Message-ID: <71428.c544246408@nixpkgs.nixlore.dev>
In-Reply-To: <71428@nixpkgs.nixlore.dev>
References: <71428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71428#issuecomment-544246408
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

SGTM. Did you make sure it doesn't break reading from `${cfg.statePath}/config/initializers` though?
