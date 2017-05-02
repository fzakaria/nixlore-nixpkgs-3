From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix documentation of emacsWithPackages
Date: Tue, 02 May 2017 14:44:26 +0000
Message-ID: <25413.c298656766@nixpkgs.nixlore.dev>
In-Reply-To: <25413@nixpkgs.nixlore.dev>
References: <25413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25413#issuecomment-298656766
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, that's quite right. `override` is for individual packages, `overrideScope` is to override the entire in-scope package set. Sorry, I thought I caught these instances!
