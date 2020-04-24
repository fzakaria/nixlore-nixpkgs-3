From: "deliciouslytyped" <deliciouslytyped@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: starting multiple x sessions
Date: Fri, 24 Apr 2020 09:31:00 +0000
Message-ID: <83646.c618907517@nixpkgs.nixlore.dev>
In-Reply-To: <83646@nixpkgs.nixlore.dev>
References: <83646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83646#issuecomment-618907517
X-GitHub-Login: deliciouslytyped
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like I forgot to follow up on this, I mostly solved my problem by discovering that SDDM can handle multiple sessions by itself, if you do the "switch user" dance. This may have some limitations but it's a start.
