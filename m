From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] evolution:configure script refers to /usr/bin/file
Date: Sat, 11 Mar 2017 16:43:42 +0000
Message-ID: <23757.c285879834@nixpkgs.nixlore.dev>
In-Reply-To: <23757@nixpkgs.nixlore.dev>
References: <23757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23757#issuecomment-285879834
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Usually, file is simply ignored. Does the build actually need it or is this just to silence the warning? If the latter, I don't think it's worth doing.
