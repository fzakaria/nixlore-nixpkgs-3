From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mu: allow gtk-free builds
Date: Thu, 05 Jan 2017 06:41:06 +0000
Message-ID: <21658.c270575219@nixpkgs.nixlore.dev>
In-Reply-To: <21658@nixpkgs.nixlore.dev>
References: <21658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21658#issuecomment-270575219
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@acowley I removed the `withMug` flag because it was seemingly unnecessary; I wasn't aware that the webkit parts didn't build on mac.  As far as I am concerned, feel free to add back the `withMug` flag, just make sure to enable it by default on linux.
