From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Create service abstraction layer (proposal, prototype)
Date: Mon, 15 Dec 2014 00:20:35 +0000
Message-ID: <5246.c66937215@nixpkgs.nixlore.dev>
In-Reply-To: <5246@nixpkgs.nixlore.dev>
References: <5246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5246#issuecomment-66937215
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

About systemd services, those should be more automatized starting from the sal services. Otherwise it becomes annoying to write services. Using an helper function like mkSystemdService = salService: otherOptions: ...
