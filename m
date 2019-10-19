From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] execlineb: change execlineb wrapper to C script
Date: Sat, 19 Oct 2019 13:49:25 +0000
Message-ID: <71357.c544145818@nixpkgs.nixlore.dev>
In-Reply-To: <71357@nixpkgs.nixlore.dev>
References: <71357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71357#issuecomment-544145818
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>> You mean there is no need to export the unwrapped one?
> Correct.

Ah, I mean we don’t lose anything and it can be helpful in some situations (e.g. if you want to get rid of the wrapper because you supply the tools manually already).
