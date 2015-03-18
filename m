From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] if users.mutableUsers is false, require root password to be set
Date: Wed, 18 Mar 2015 16:15:29 +0000
Message-ID: <5329.c83040115@nixpkgs.nixlore.dev>
In-Reply-To: <5329@nixpkgs.nixlore.dev>
References: <5329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5329#issuecomment-83040115
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We could warn if neither root nor any of the wheel users are accessible (where "accessible" means having no password or authorized SSH keys).
