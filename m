From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Many Travis tests are failing due to xen not working on i686
Date: Fri, 10 Mar 2017 15:14:01 +0000
Message-ID: <23690.c285694001@nixpkgs.nixlore.dev>
In-Reply-To: <23690@nixpkgs.nixlore.dev>
References: <23690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23690#issuecomment-285694001
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We should be setting `NIXPKGS_ALLOW_BROKEN = 1` in the builder environment.
