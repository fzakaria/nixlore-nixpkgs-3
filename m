From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fail2ban:Enable jails by default
Date: Sat, 02 Jan 2016 18:14:28 +0000
Message-ID: <11958.c168413450@nixpkgs.nixlore.dev>
In-Reply-To: <11958@nixpkgs.nixlore.dev>
References: <11958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11958#issuecomment-168413450
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could it be that fail2ban switched their default value for the "enabled" property from True to False in a recent update? (I'm pretty sure the ssh jail defined by NixOS used to be enabled by default.)
