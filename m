From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arx-libertatis: init at version 2016-02-02
Date: Thu, 04 Feb 2016 23:09:22 +0000
Message-ID: <12825.c180096160@nixpkgs.nixlore.dev>
In-Reply-To: <12825@nixpkgs.nixlore.dev>
References: <12825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12825#issuecomment-180096160
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've pushed several changes in https://github.com/NixOS/nixpkgs/commit/20af4b828727110ddbf205beccc0baaf314f81c9. The most interesting is that we now set proper DATA_DIR, so that running game from any place works (it doesn't rely on itself being installed system- or even profile-wide).
