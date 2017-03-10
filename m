From: "moretea" <moretea@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] WIP: Move printing of warnings out of nix-evaluation
Date: Fri, 10 Mar 2017 22:58:14 +0000
Message-ID: <23592.c285808240@nixpkgs.nixlore.dev>
In-Reply-To: <23592@nixpkgs.nixlore.dev>
References: <23592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23592#issuecomment-285808240
X-GitHub-Login: moretea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@grahamc interesting suggestion.
Like this? 

![image](https://cloud.githubusercontent.com/assets/99988/23816413/f0032eda-05ec-11e7-858e-63b03ab3cd1a.png)

I checked that PAM is not tripped if this file is missing, so this would be pretty safe to use.

Should we  spam _all_ users with this message?
