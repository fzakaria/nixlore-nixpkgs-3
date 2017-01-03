From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ntp: make timesyncd the new default
Date: Tue, 03 Jan 2017 23:20:10 +0000
Message-ID: <21160.c270253860@nixpkgs.nixlore.dev>
In-Reply-To: <21160@nixpkgs.nixlore.dev>
References: <21160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21160#issuecomment-270253860
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ericson2314 timesyncd is enabled by default, that's why we disable it. If somebody explicitly configure multiple time server/clients, we should not block this at the moment as we cannot distinguish if this was indented.
