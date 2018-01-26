From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Error while building Sage
Date: Fri, 26 Jan 2018 13:52:40 +0000
Message-ID: <31714.c360790000@nixpkgs.nixlore.dev>
In-Reply-To: <31714@nixpkgs.nixlore.dev>
References: <31714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31714#issuecomment-360790000
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It works!

The PR is here: https://github.com/NixOS/nixpkgs/pull/34291
And in case somebody can't wait for it to land in unstable, here's the commit cherry-picket on top of the latest unstable: https://github.com/timokau/nixpkgs/tree/sage-fix-shebangs-unstable
