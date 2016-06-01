From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] krita: init at 3.0
Date: Wed, 01 Jun 2016 11:10:50 +0000
Message-ID: <15891.c222962177@nixpkgs.nixlore.dev>
In-Reply-To: <15891@nixpkgs.nixlore.dev>
References: <15891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15891#issuecomment-222962177
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ouch, thanks for pointing this out. cc @ttuegel -- because IIUC we still need at least one more Qt mass rebuild to address #15498 anyway, would you mind bumping Qt 5.6 patchlevel too? (asking because it would likely be you who would push the rebuildy patches, so it's easier from your side to avoid two rebuilds).
