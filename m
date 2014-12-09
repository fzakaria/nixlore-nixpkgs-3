From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Postgresql: multiple instances, OpenSSL, flexible configuration
Date: Tue, 09 Dec 2014 14:44:59 +0000
Message-ID: <5271.c66292446@nixpkgs.nixlore.dev>
In-Reply-To: <5271@nixpkgs.nixlore.dev>
References: <5271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5271#issuecomment-66292446
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra I'm talking about completely replacing the current module with `services.postgresql.<instance>`. Wrong, nothing. But I'd prefer if all the services would have this format.
