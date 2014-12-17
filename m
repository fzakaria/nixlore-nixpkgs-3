From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Create service abstraction layer (proposal, prototype)
Date: Wed, 17 Dec 2014 06:57:17 +0000
Message-ID: <5246.c67284143@nixpkgs.nixlore.dev>
In-Reply-To: <5246@nixpkgs.nixlore.dev>
References: <5246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5246#issuecomment-67284143
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @7c6f434c in fact there is another way, the way I understand @offlinehacker is doing it, namely the SAL adapts the config to the needs of the supervisor. This implies that as much of the logic as possible should go into the SAL.

I think this logic will have to become libraries that process a full 
config into a tailored one, because otherwise each new supervisor will
create a maintenance burden for almost every service.
