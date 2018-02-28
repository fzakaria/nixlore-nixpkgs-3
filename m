From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Convert maintainer file entries to attributes, add github handles
Date: Wed, 28 Feb 2018 17:38:50 +0000
Message-ID: <36119.c369319530@nixpkgs.nixlore.dev>
In-Reply-To: <36119@nixpkgs.nixlore.dev>
References: <36119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36119#issuecomment-369319530
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How hard would it be to check if given handle contributed to the nixpkgs repo and (manually) fix those that did not?

Probably not very, might be sensible to use the Github API for that and rewrite the script (in the commit) a bit.
