From: "reardencode" <reardencode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ntpd: insecure config, no way to modify it
Date: Mon, 19 Nov 2018 22:25:29 +0000
Message-ID: <50732.c440064101@nixpkgs.nixlore.dev>
In-Reply-To: <50732@nixpkgs.nixlore.dev>
References: <50732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50732#issuecomment-440064101
X-GitHub-Login: reardencode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I added a link to the NTP documentation on the topic in the latest commit to my PR.  Are you looking for something like this to be directly in the options?
```
Without these restrictions, ntpd can be completely reconfigured by anyone, used as a DDoS reflector, etc.
```
