From: "edwtjo" <edwtjo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Sane default configuration for sabnzbd module
Date: Tue, 05 May 2015 08:12:21 +0000
Message-ID: <7680.c98989332@nixpkgs.nixlore.dev>
In-Reply-To: <7680@nixpkgs.nixlore.dev>
References: <7680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7680#issuecomment-98989332
X-GitHub-Login: edwtjo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I must have been dreaming again.. Anyway there isn't a formed consensus on these things. I personally don't care that the integer value for the group doesn't match up with the uid value. I care that the default username and groupname match the servicename and that there is a default. The important thing is that the value isn't just changed on rut. If you decide to change a uid/gid value then you need to migrate previous installations using something like an activation chown/chmod checker. This doesn't seem to be the issue here since you're adding a new group.
