From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/licenses: use https where possible
Date: Sun, 19 Apr 2020 23:06:56 +0000
Message-ID: <85517.c616240672@nixpkgs.nixlore.dev>
In-Reply-To: <85517@nixpkgs.nixlore.dev>
References: <85517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85517#issuecomment-616240672
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you! Manual testing reveals that two licenses are directing towards broken websites (`eapl` and `amd`), but trying the `http` version of them wasn't any better, so… meh.

Merging, if you feel motivated about fixing up the links and/or straight removing the licenses (if they aren't used anywhere in nixpkgs), feel free to submit a subsequent PR, it'd be great!
