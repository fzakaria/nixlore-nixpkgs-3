From: "langston-barrett" <langston-barrett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] urxvtd service: init
Date: Thu, 06 Oct 2016 01:51:05 +0000
Message-ID: <19209.c251847826@nixpkgs.nixlore.dev>
In-Reply-To: <19209@nixpkgs.nixlore.dev>
References: <19209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19209#issuecomment-251847826
X-GitHub-Login: langston-barrett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, I think the current solution to the environment variables will be fine. It pollutes every user's env just a little, but I can't imagine anything harmful will come of it. I've tested it and it's working. Once we figure out the whole target business, this will be ready to go.
