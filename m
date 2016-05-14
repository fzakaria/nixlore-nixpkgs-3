From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] racerd: init at 0.1.1
Date: Sat, 14 May 2016 07:13:18 +0000
Message-ID: <15444.c219205409@nixpkgs.nixlore.dev>
In-Reply-To: <15444@nixpkgs.nixlore.dev>
References: <15444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15444#issuecomment-219205409
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`fetchurl` will not do anything if a file matching the given hash exists in the store already, so it's possible for the hash to become invalidated without you noticing.
