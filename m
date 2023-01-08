From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: localtimed fails to set time zone
Date: Sun, 08 Jan 2023 21:26:57 +0000
Message-ID: <68489.c1374931216@nixpkgs.nixlore.dev>
In-Reply-To: <68489@nixpkgs.nixlore.dev>
References: <68489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68489#issuecomment-1374931216
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> On `unstable` this seems to conflict with having `time.timeZone` set. This disables setting timezone through `timedatectl` and localtimed reports "Failed to set timezone: ".
> 
> Removing `time.timeZone` fixes localtimed.

I'm not sure what you mean here. As you can see from [my last comment](https://github.com/NixOS/nixpkgs/issues/68489#issuecomment-1332798989) I no longer have `time.timeZone` set, and I don't see "Failed to set timezone" anymore, but localtimed still doesn't do what it's supposed to. Did you mean to say that there are some new patches on unstable which have fixed the remaining issues?
