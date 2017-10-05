From: "pstn" <pstn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: system.stateVersion behavior undocumented when containers are used
Date: Thu, 05 Oct 2017 13:54:48 +0000
Message-ID: <30056.c334472060@nixpkgs.nixlore.dev>
In-Reply-To: <30056@nixpkgs.nixlore.dev>
References: <30056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30056#issuecomment-334472060
X-GitHub-Login: pstn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```system.StateVersion``` is different from other variables because it gets set by default during installation because it always should be set on a system. Since I'm not the only one who got this problem, I think it would be nice if there was a warning in the documentation to set it yourself when setting up containers.
