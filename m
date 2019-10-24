From: "exFalso" <exFalso@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add SGX packages
Date: Thu, 24 Oct 2019 09:05:21 +0000
Message-ID: <71529.c545822228@nixpkgs.nixlore.dev>
In-Reply-To: <71529@nixpkgs.nixlore.dev>
References: <71529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71529#issuecomment-545822228
X-GitHub-Login: exFalso
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I removed the elf2sgxs tool, it's a bit of an overkill to add a nightly rust version just for that. Perhaps first we should have proper nightly support
