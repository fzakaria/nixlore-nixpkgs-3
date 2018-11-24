From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs-slim-10_x: 10.12.0 -> 11.2.0
Date: Sat, 24 Nov 2018 20:19:17 +0000
Message-ID: <50677.c441393100@nixpkgs.nixlore.dev>
In-Reply-To: <50677@nixpkgs.nixlore.dev>
References: <50677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50677#issuecomment-441393100
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR seems to be invalid: we support multiple versions of nodejs and ship attribute names in such as `nodejs-10_x` or `nodejs-11_x`. Altering v10 to build v11 seems wrong here.

Furthermore this is a duplicate to #49453 and #48911.

@ryantm I'm not sure how to properly implement this, but it would be certainly better to either completely skip nodejs or to fix the bot to bump packages which support multiple versions properly :)
