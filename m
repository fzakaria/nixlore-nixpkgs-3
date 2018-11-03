From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlab: refactor and fix test
Date: Sat, 03 Nov 2018 13:34:49 +0000
Message-ID: <49658.c435588461@nixpkgs.nixlore.dev>
In-Reply-To: <49658@nixpkgs.nixlore.dev>
References: <49658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49658#issuecomment-435588461
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

yes, and the API only seems to support authentication via oauth tokens and personal access tokens, so having a rake task to create these seems to be a sensible thing to do…
