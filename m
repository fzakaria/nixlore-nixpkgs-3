From: "ocharles" <ocharles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Old PostgreSQL installations no longer work
Date: Wed, 02 Apr 2014 17:07:55 +0000
Message-ID: <2097.c39356543@nixpkgs.nixlore.dev>
In-Reply-To: <2097@nixpkgs.nixlore.dev>
References: <2097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2097#issuecomment-39356543
X-GitHub-Login: ocharles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think there is a real issue with having `root` as a user, as there's now a massive disconnect for me when I'm administrating NixOS machines or other machines. One option is to maybe somehow connect as root and run an `ALTER USER` statement to switch over to `postgres`. It would be a real shame if NixOS has to forever stick with `root` because of (imo) a bad decision in the past.
