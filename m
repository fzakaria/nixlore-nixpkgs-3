From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] postgresql_11: init at 11.0
Date: Sun, 21 Oct 2018 15:09:17 +0000
Message-ID: <48664.c431676741@nixpkgs.nixlore.dev>
In-Reply-To: <48664@nixpkgs.nixlore.dev>
References: <48664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48664#issuecomment-431676741
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Because that would be inconsistent with the rest of nixpkgs.

On further investigation I note that there are packages that separate name and version with an underscore, eg ruby_2_4. But most seem to be in the `postgres96` style. I’d like to see that more consistent (and if one form were to be preferred I’d rather the one with underscores), but I think that is out of scope here.
