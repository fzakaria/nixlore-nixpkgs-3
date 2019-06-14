From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Deprecate types.loaOf
Date: Fri, 14 Jun 2019 08:17:29 +0000
Message-ID: <63103.c502015780@nixpkgs.nixlore.dev>
In-Reply-To: <63103@nixpkgs.nixlore.dev>
References: <63103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63103#issuecomment-502015780
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, I removed the attempts to replace loaOf with attrsOf and added a deprecation warning.
I don't know how to do something like that though
