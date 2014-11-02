From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: graphite database has incorrect permissions
Date: Sun, 02 Nov 2014 14:23:11 +0000
Message-ID: <1745.c61408472@nixpkgs.nixlore.dev>
In-Reply-To: <1745@nixpkgs.nixlore.dev>
References: <1745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1745#issuecomment-61408472
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For what it's worth, there are more problems with graphite. I just committed 96a7e65c370733e74132836479711948c6824697, which probably breaks the service for new users, but prevents a `graphite` user to be created on every NixOS machine out there regardless of whether it uses graphite or not.
