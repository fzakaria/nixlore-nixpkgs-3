From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] PBIS AD login integration
Date: Mon, 27 Jan 2020 12:25:23 +0000
Message-ID: <78351.c578723941@nixpkgs.nixlore.dev>
In-Reply-To: <78351@nixpkgs.nixlore.dev>
References: <78351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78351#issuecomment-578723941
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Pros: no need to manage IDs.

Oh... you could add `map passwd uidNumber objectSid:YOUR_OBJECT_SID` to `users.ldap.daemon.extraConfig` and have the same result. Is that the only reason?
