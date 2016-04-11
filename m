From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd service: enable systemd-remount-fs in containers
Date: Mon, 11 Apr 2016 07:19:04 +0000
Message-ID: <14486.c208196808@nixpkgs.nixlore.dev>
In-Reply-To: <14486@nixpkgs.nixlore.dev>
References: <14486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14486#issuecomment-208196808
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cstrahan it was for an alternative implementation, but it turned out that it couldn't be made to work; the version I ended up using was an uglier variant that doesn't require this PR.
EDIT: see https://github.com/NixOS/nixpkgs/pull/14372#issuecomment-207355266
